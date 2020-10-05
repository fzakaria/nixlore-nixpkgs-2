From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Mon, 05 Oct 2020 08:51:53 +0000
Message-ID: <99604.rc499439994@nixpkgs.nixlore.dev>
In-Reply-To: <99604.rc499323627@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.rc499323627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r499439994
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "cagebreak";
> +  version = "1.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "project-repo";
> +    repo = "cagebreak";
> +    rev = version;
> +    sha256 = "+Ww1rsUR7qe/BixLPR8GiRc3C6QmpLzWpT2wym8b4/M=";

The hash here is encoded in base64, which is the default format in the next nix version. I'm assuming the author is actually using this. In nix we've added SRI hashes, which looks like
```
 hash = "sha256-NrhcUFQM+L66KaDRRpAoC+z5s54a+1fqEepTRXVZ5Qs=";
```

Currently nixpkgs is a mix of both of these, as there's no official precedent to move all of the hashes to the new format. Likely when Nix 3.0 is released nixpkgs will change over incrementally.
