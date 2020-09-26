From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiver: 3.3.0 -> 3.3.1
Date: Sat, 26 Sep 2020 12:49:50 +0000
Message-ID: <98817.rc495453756@nixpkgs.nixlore.dev>
In-Reply-To: <98817.rc495375848@nixpkgs.nixlore.dev>
References: <98817@nixpkgs.nixlore.dev> <98817.rc495375848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98817#discussion_r495453756
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archiver/default.nix b/pkgs/applications/misc/archiver/default.nix
> @@ -5,16 +5,18 @@
> [...]
> -    sha256 = "1yr2jhidqvbwh1y08lpqaidwpr5yx3bhvznm5fc9pk64s7z5kq3h";
> +    sha256 = "1izr9znw3mbqpg85qkl1pad5hash531h3dpwbji5w2af2i6x4ga3";
>    };
>  
> -  vendorSha256 = "1ikrgl03r9zkn86kxkqi2kf540g3qzzz24i5wvh6g3d5q49nygl9";
> +  vendorSha256 = "1rqhra3rfarq8f750zszkrm0jcsxa4sjbfpmcdlj5z000df699zq";
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version} -X main.commit=${src.rev} -X main.date=unknown" ];

In this specific case it doesn't really matter, because [`date` would be an empty string](https://github.com/mholt/archiver/blob/v3.3.1/cmd/arc/main.go#L30); but in general we should avoid recording the current date for reproducible builds https://reproducible-builds.org/docs/timestamps/
