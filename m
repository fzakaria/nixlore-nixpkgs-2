From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: use resholvePackage
Date: Sat, 29 Jan 2022 01:24:22 +0000
Message-ID: <154190.rc794978345@nixpkgs.nixlore.dev>
In-Reply-To: <154190.rc794974595@nixpkgs.nixlore.dev>
References: <154190@nixpkgs.nixlore.dev> <154190.rc794974595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154190#discussion_r794978345
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -1,18 +1,43 @@
> [...]
>    nativeBuildInputs = [ installShellFiles ];
>  
>    src = fetchFromGitHub {
>      owner  = "TheLocehiliosan";
>      repo   = "yadm";
>      rev    = version;
> -    sha256 = "sha256-bgiRBlqEjDq0gQ0+aUWpFDeE2piFX3Gy2gEAXgChAOk=";
> +    hash   = "sha256-bgiRBlqEjDq0gQ0+aUWpFDeE2piFX3Gy2gEAXgChAOk=";

Now that you bring it up, I'm not really certain about this.

I've inferred from the introduction of SRI hashes and their use in the CLI toolchain that the long-term goal was transitioning from `sha256 = "<hash>"` to `hash = "<algo>-hash"`, so I generally do these whenever I'm already touching a hash and ignore them otherwise.

This specific case is an outlier because I actually converted this back before an r-ryantm bump in https://github.com/NixOS/nixpkgs/commit/36e1c8753ceabca303fbc0d9600663afbb22957f which left the attr as sha256 but updated the format to SRI. using both the sha256 attr and SRI seemed redundant to me, so I kept the name change when I resolved conflicts even though I wasn't otherwise touching it.
