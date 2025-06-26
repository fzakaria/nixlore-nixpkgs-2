From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gke-gcloud-auth-plugin
Date: Thu, 26 Jun 2025 19:03:23 +0000
Message-ID: <182856.c3009621304@nixpkgs.nixlore.dev>
In-Reply-To: <182856@nixpkgs.nixlore.dev>
References: <182856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182856#issuecomment-3009621304
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to write the same thing for your `home.packages` entry is as follows:
```nix
(google-cloud-sdk.withExtraComponents (
  with google-cloud-sdk.components;
  [
    gke-gcloud-auth-plugin
  ]
))
```
I adapted that from @kittydoor's https://github.com/NixOS/nixpkgs/issues/377779#issue-2818823414.
