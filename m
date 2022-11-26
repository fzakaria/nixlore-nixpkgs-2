From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 26 Nov 2022 09:37:02 +0000
Message-ID: <201859.c1328014482@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328014482
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The potential security issues will be entirely irrelevant when the tool is used during build-time

Did you see the advisory of CVE-2020-27619? It's about calling `eval()` on HTTP content in the CPython test suite, so it's very much not *irrelevant*, even if the build is sandboxed and Nix was designed considering this attack scenario (which I'm not sure it was). What if the Python interpreter is compromised as a result of the RCE during the build? All dependent python packages would become compromised too: I'd rather not risk a sort of "trusting trust"on a whole lot of packages if it can be avoided with a few patches.
