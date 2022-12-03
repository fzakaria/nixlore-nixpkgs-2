From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle-emacs: init at 2022
Date: Sat, 03 Dec 2022 16:14:22 +0000
Message-ID: <198234.c1336191230@nixpkgs.nixlore.dev>
In-Reply-To: <198234@nixpkgs.nixlore.dev>
References: <198234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198234#issuecomment-1336191230
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The isabelle 2022 PR was merged now, but you probably won't need this PR at all. For example this is how I use a development version of HOL:
```nix
    isabelle.overrideAttrs (_:
        let
          src_dev = fetchhg {
            url = "https://isabelle.sketis.net/repos/isabelle";
            rev = "fc35dc967344";
            sha256 = "0a473wjhkg39vy16jrmv621q8l3byr34wh2qxa152f77fbn82lnp";
          };
          zstd = fetchzip {
            url = "https://isabelle.in.tum.de/components/zstd-jni-1.5.2-5.tar.gz";
            sha256 = "052dxzwll5q85i2wwlg4gy7y462b6s10iaxxcjkh2cnsxs8qls66";
          };
        in {
          prePatch = ''
            rm -r src/
            cp -r ${src_dev}/src ./
            cp ${src_dev}/etc/build.props etc/
            chmod -R +w ./src

            name='contrib/zstd-jni-1.5.2-5'
            echo $name >> etc/components
            mkdir -p $name
            cp -r ${zstd}/* $name
            chmod -R +w $name
          '';
        }
      )
```

The zstd bit is only because a new dependency was added since the release of Isabelle2022 so that is not applicable to you
