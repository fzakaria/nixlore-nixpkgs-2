From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/graalvm: add graaljs installable
Date: Fri, 20 Jan 2023 15:35:59 +0000
Message-ID: <209060.c1398569897@nixpkgs.nixlore.dev>
In-Reply-To: <209060@nixpkgs.nixlore.dev>
References: <209060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209060#issuecomment-1398569897
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I add it explicitly: 

```
  nixpkgs = {
    overlays = [
      (self: super: {
        jdk = self.fullGraal17.override { };
        jre = self.fullGraal17.override { };
        scala = super.scala.override { jre = self.fullGraal17; };

        fullGraal17 = super.graalvmCEPackages.mkGraal {
          config = {
            x86_64-linux = {
              products = [
                "graalvm-ce"
                "native-image-installable-svm"
                "js-installable-svm"
              ];
              arch = "linux-amd64";
            };
          };
          defaultVersion = "22.3.0";
          javaVersion = "17";
        };

        fullGraal11 = super.graalvmCEPackages.mkGraal {
          config = {
            x86_64-linux = {
              products = [
                "graalvm-ce"
                "native-image-installable-svm"
                "js-installable-svm"
              ];
              arch = "linux-amd64";
            };
          };
          defaultVersion = "22.3.0";
          javaVersion = "11";
        };
      })
    ];
  };

  environment.systemPackages = with pkgs; [
    pkgs.fullGraal17
    (pkgs.lowPrio pkgs.fullGraal11)
  ];
```
