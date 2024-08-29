From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gke-gcloud-auth-plugin
Date: Thu, 29 Aug 2024 22:00:57 +0000
Message-ID: <182856.c2319115082@nixpkgs.nixlore.dev>
In-Reply-To: <182856@nixpkgs.nixlore.dev>
References: <182856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182856#issuecomment-2319115082
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reasons that are unclear to me, when using home-manager I had to do
```
let
  gcloud = pkgs.google-cloud-sdk.withExtraComponents [ pkgs.google-cloud-sdk.components.gke-gcloud-auth-plugin ];
in
{
...
  home.packages = with pkgs; [
    gcloud
  ];
}
```
