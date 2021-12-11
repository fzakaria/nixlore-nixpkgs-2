From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Semi-automatic replacement fetchPyPi with fetchFromGitHub
Date: Sat, 11 Dec 2021 20:55:22 +0000
Message-ID: <150251.c991781313@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251#issuecomment-991781313
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I convinced many upstream projects to provide release archives, sometimes even signed ones, during my days in Debian, but now I will disagree that release archives _should be_ primary distribution means.

Let us consider common case of project that uses public git as version control, tags for release and also provides release archive, like [GNU Hello](https://git.savannah.gnu.org/cgit/hello.git/tag/?h=v2.10). So what are reasons to prefer maintainer-provided release archive to auto-generated git archive, or via versa?

1. Maintainer releases normally include auto-generated architecture/OS-independent resources, like outputs of yacc(1), bison(1) and autoconf(1). On other hand, git-generated archive would require more build tools and deeper understanding of build process. This is advantage for casual user, but irrelevant for distributions at best. At worst, they tempt distribution maintainer into not doing their job properly and not using, e. g autoreconfHook.

2. Maintainer releases are rarely (raise hand if you ever did it) verified, either on their own nor to match content of the git repository, while (hopefully) thousands of eyes are gazing at git repository. So from social/trust point of view, automatic git archive is preferred.

3. For languages with built-in "download and run code from the Internet" functionality, there is incentive to omit optional resources to reduce archive size. While distribution also benefits from smaller release archive, win is pretty small, and only for distribution maintainers or CI, while pain of figuring out whether something useful was omitted is much bigger. Keep in mind, distribution end user does not care about side of inputs, only about size of outputs. On other hand, if git snapshot is incomplete, we have much, much bigger problem.

4. If upstream git hosting does not provide release download functionality, whole git repository will need to be cloned to make snapshot of single commit. This is quite inefficient, but extremely rare -- cgit, gitweb, github, gitlab, sourcehut, repo.or.cz -- they all provide this functionality.

In summary, in world dominated by public git, maintainer releases are useless at best.
