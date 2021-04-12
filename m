From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Mon, 12 Apr 2021 18:26:54 +0000
Message-ID: <119236.c818030573@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-818030573
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm missing something in #76542, but it seems to be that it's
about making sure that ::1's canonical hostname is always localhost.

Yes, that's correct.

> I do not propose changing this.  I just want the FQDN and hostname to show
up as aliases.

Oh, sorry, I didn't read the second example carefully enough (`('localhost', ['atuin.qyliss.net', 'atuin'], ['::1'])` but I somehow only read `atuin.qyliss.net`) - my bad.

> Are you saying it's intentional that they don't?

Unfortunately yes. IIRC it's not possible to add the aliases in the second case without breaking either `hostname -f` or `::1` not resolving back to `localhost`. The only solution that I see potentially working is `::1 localhost atuin.qyliss.net` - i.e. with only the FQDN, not the hostname (`atuin`) - because IIRC `hostname -f` will use `gethostname()` to get `atuin` and then determine the FQDN using `gethostbyname("atuin")` (i.e. `gethostbyname(gethostname())`).

> I read the man page I quoted earlier as saying that it's invalid, but
there's definitely some ambiguity.

I'm reading "should" as a recommendation (while invalid = parsing fails, etc.) - or how RFCs use it:
> 3. SHOULD   This word, or the adjective "RECOMMENDED", mean that there
   may exist valid reasons in particular circumstances to ignore a
   particular item, but the full implications must be understood and
   carefully weighed before choosing a different course.

But I get what you mean, I'm just using/weighting (in)valid differently.
