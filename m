From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: init at 0.14.0
Date: Wed, 11 Aug 2021 15:37:30 +0000
Message-ID: <133224.rc686949571@nixpkgs.nixlore.dev>
In-Reply-To: <133224.rc686866090@nixpkgs.nixlore.dev>
References: <133224@nixpkgs.nixlore.dev> <133224.rc686866090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133224#discussion_r686949571
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sherlock/fix-resources-location.patch b/pkgs/tools/security/sherlock/fix-resources-location.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/sherlock/sherlock.py
> ++++ b/sherlock/sherlock.py
> +@@ -562,7 +562,7 @@ def main():
> +     # Create object with all information about sites we are aware of.
> +     try:
> +         if args.local:
> +-            sites = SitesInformation(os.path.join(os.path.dirname(__file__), 'resources/data.json'))
> ++            sites = SitesInformation(os.path.join('/share', 'resources/data.json'))

Thank you for pointing it out. I was blindly confident running without "--local" flag which pulls data.json from github repo.
