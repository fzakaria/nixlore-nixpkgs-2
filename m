From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Fri, 07 Jan 2022 18:25:10 +0000
Message-ID: <150837.c1007634159@nixpkgs.nixlore.dev>
In-Reply-To: <150837@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#issuecomment-1007634159
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello

I tested this pr the following way

i used [https://github.com/nix-community/nixos-generators](https://github.com/nix-community/nixos-generators) + flake to create my image locally
```nix
{
  inputs = {
    nixpkgs.url = "github:abbradar/nixpkgs/google-guest-agent";
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, nixos-generators, ... }: {
    packages.x86_64-linux = {
      gce = nixos-generators.nixosGenerate {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        format = "gce";
      };
    };
  };
}
```

then `nix build .#gce `

i pushed the tar.gz on a bucket. then made a vm image from it

both login from gcp console works (with metadata, with ssh-key)
the agent does push my public keys properly
![image](https://user-images.githubusercontent.com/8208767/148590257-4aa6a253-ba56-482e-bba4-feb5c30c2db8.png)


also it works with 
`gcloud beta compute ssh --zone "europe-west1-b" "instance-1"  --tunnel-through-iap --project "myproject"`
