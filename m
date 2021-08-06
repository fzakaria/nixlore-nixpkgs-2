From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] fragments: init at 2.0-unstable
Date: Fri, 06 Aug 2021 03:01:03 +0000
Message-ID: <132819.rc683912972@nixpkgs.nixlore.dev>
In-Reply-To: <132819.patch.d8ad340b532b@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev> <132819.patch.d8ad340b532b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819#discussion_r683912972
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  version = "1.5";
> +
> +  src = fetchgit {
> +    url = "https://gitlab.gnome.org/World/Fragments";
> +    rev = version;
> +    fetchSubmodules = true;
> +    sha256 = "0x1kafhlgyi65l4w67c24r8mpvasg3q3c4wlgnjc9sxvp6ki7xbn";
> +  };

can you perhaps use
```nix
fetchFromGitLab {
  domain = "gitlab.gnome.org";
  owner = "World";
  repo = "Fragments";
  rev = version;
  fetchSubmodules = true;
  sha256 = "0x1kafhlgyi65l4w67c24r8mpvasg3q3c4wlgnjc9sxvp6ki7xbn";
}
```
