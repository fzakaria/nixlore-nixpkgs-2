From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Wed, 14 Apr 2021 18:19:43 +0000
Message-ID: <119236.c819733458@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-819733458
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Are you saying it's intentional that they don't?
>
> Unfortunately yes. IIRC it's not possible to add the aliases in the
> second case without breaking either `hostname -f` or `::1` not
> resolving back to `localhost`. The only solution that I see
> potentially working is `::1 localhost atuin.qyliss.net` - i.e. with
> only the FQDN, not the hostname (`atuin`) - because IIRC `hostname -f`
> will use `gethostname()` to get `atuin` and then determine the FQDN
> using `gethostbyname("atuin")` (i.e. `gethostbyname(gethostname())`).

Well, one solution would be to switch to a hostname implementation that
works properly, like the one in inetutils.  I haven't done a lot of
research into what the other differences are.  Do you know anything
about that or have any opinions on it?
