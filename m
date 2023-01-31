From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Tue, 31 Jan 2023 07:02:41 +0000
Message-ID: <212331.rc1091524173@nixpkgs.nixlore.dev>
In-Reply-To: <212331.rc1091510141@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.rc1091510141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1091524173
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laspy/default.nix b/pkgs/development/python-modules/laspy/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    laszip
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ pname "laszip" ];

No, because laszip is a runtime dependency that changes the conditional import behavior of laspy if it's available. It's best to include it in order to test the program is going to work correctly.
