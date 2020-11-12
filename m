From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea cannot use Postfix sendmail
Date: Thu, 12 Nov 2020 16:06:57 +0000
Message-ID: <103446.c726173705@nixpkgs.nixlore.dev>
In-Reply-To: <103446@nixpkgs.nixlore.dev>
References: <103446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103446#issuecomment-726173705
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen those upstream unit configuration files and I am worried that this will get us into a situation where the unit files are not doing exactly what we want and might silently break with a package upgrade. We are already letting a lot of stuff slip in our package updates. IMHO we can only accept upstream units if they are a) proven of better quality then what we are doing b) we have an extensive test suite to verify our module is still compatible with the upstream units. Having spent time on the unbound unit I do not see a way to contribute my version of the unit file upstream (since they have other opinions) but theirs isn't really compatible with our way of deploying services. Using their unit here would have be a net loss for us.

Just using the upstream unit is the cheap way out. We should have proper package and module maintainers that take care of adjusting those few lines of configuration when they are upgrading their packages.
