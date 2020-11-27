From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slackcat: init at 1.6
Date: Fri, 27 Nov 2020 23:10:29 +0000
Message-ID: <96222.rc531804690@nixpkgs.nixlore.dev>
In-Reply-To: <96222.patch.661129cb45da@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev> <96222.patch.661129cb45da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222#discussion_r531804690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slackcat/default.nix b/pkgs/tools/networking/slackcat/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +  goDeps = ./deps.nix;
> +  meta = with stdenv.lib; {
> +    description = "CLI utility to post files and command output to slack";
> +    homepage = "http://slackcat.chat/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nasadorian ];
> +  };

```suggestion
  version = "1.6";

  src = fetchFromGitHub {
    owner = "bcicen";
    repo = "${pname}";
    rev = "v${version}";
    sha256 = "1ha9b2dffpxqs159ldqdh1aibn3316xab19vdn2yjgk8r508wm31";
  };

  goPackagePath = "github.com/bcicen/slackcat";

  meta = with stdenv.lib; {
    description = "CLI utility to post files and command output to slack";
    homepage = "http://slackcat.chat/";
    license = licenses.mit;
    maintainers = with maintainers; [ nasadorian ];
  };
```

buildGoPackage is legacy and nowday we prefer buildGoModule. Please switch to that.
