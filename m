From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Thu, 03 Sep 2020 13:50:40 +0000
Message-ID: <91121.c686506114@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-686506114
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the journal-grepping approach is brittle here; I feel especially uncomfortable with the magic numbers in the `journalctl` commands. The nginx reload should also be irrelevant to the new certs being in place in the filesystem, right? This suggests to me that the finished target is reached erroneously.
> 
> Additionally, a suggestion to make the code and error message clearer: perform the string processing in python rather than building that big pipeline? something like (this code probably won't work OOtB!)
> 
> ```python
> print("Expected issuer: issuer")
> actual_issuer = node.succeed(f"openssl x509 -noout -issuer -in /var/lib/acme/{cert_name}/{fname}").partition("=")[2]
> print("Certificate issuer:", actual_issuer)
> assert issuer == actual_issuer
> ca_subject = node.succeed(f"openssl x509 -noout -subject -in /var/lib/acme/{cert_name}/chain.pem").partition("=")[2]
> print("CA subject:", ca_subject)
> assert issuer == ca_subject
> ```
> 
> (I love [python 3.6's formatted string literals](https://docs.python.org/3/reference/lexical_analysis.html#f-strings))

Hah so 2 things here, 1) I didn't know that node.succeed actually returned anything I'll totally change to that :smile: and 2) I know for fact that the finished target is reached too early, but there's nothing I can do about it in systemd because for both web servers the way reloads are conducted is through process signals (SIGUSR or SIGHUP), which won't wait for the relevant worker processes to restart.

I think I'm going to tear out that journal grepping entirely in favour of simply adding some retry logic to the curl/openssl tests, which will be easier to maintain in the long run.
