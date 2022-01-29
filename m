From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-swag: enable automatic updating by r-ryantm
Date: Sat, 29 Jan 2022 04:55:22 +0000
Message-ID: <156811.c1024834605@nixpkgs.nixlore.dev>
In-Reply-To: <156811@nixpkgs.nixlore.dev>
References: <156811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156811#issuecomment-1024834605
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StephenWithPH I believe you now need another commit containing this:
```nix
  passthru = {
     updateScript = genericUpdater {
       inherit pname version;
       versionLister = "${common-updater-scripts}/bin/list-git-tags ${src.meta.homepage}";
       rev-prefix = "v";
       ignoredVersions = ".(rc|beta).*";
     };
   };
```

to switch the auto updating on.
