From: "crschnick" <crschnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Sun, 15 Oct 2023 00:56:15 +0000
Message-ID: <259855.rc1359694060@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1359692235@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1359692235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1359694060
X-GitHub-Login: crschnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    x86_64-linux = "x86_64";
> +    aarch64-linux = "arm64";
> +  }.${system} or throwSystem;
> +
> +  sha256 = {
> +    x86_64-linux = "VmJa0DqnFSzq4wJ+HchguDK4tMeKP/XaE2MidXfootM=";
> +    aarch64-linux = "LdXfhZK4n8HqN1u/rKIIZhFk7fREXbTuAzyvvhFR6Lo=";
> +  }.${system} or throwSystem;

Yeah right now they are just used for fetching the source but I think it is good to have the arch variables there for the future as I might have to add some architecture specific parts as both versions are not the same, mainly due to the x86-64 version using musl and the arm version not using it.
