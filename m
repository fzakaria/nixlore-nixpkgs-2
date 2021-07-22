From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Thu, 22 Jul 2021 11:34:16 +0000
Message-ID: <125404.r712635045@nixpkgs.nixlore.dev>
In-Reply-To: <125404@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#pullrequestreview-712635045
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The basics seem to work fine (have had it running for a few days) but I ran into issues with the GeoIP functionality:

```
Jul 22 11:18:37 sit-dmarc systemd[110378]: geoipupdate.service: Failed to set up mount namespacing: /run/systemd/unit-root/var/lib/GeoIP: No such file or directory
Jul 22 11:18:37 sit-dmarc systemd[110378]: geoipupdate.service: Failed at step NAMESPACE spawning /nix/store/76cgl4cimkccfqxiif4grby42am1i22i-start-pre-full-privileges: No such file or directory
```
When the `geoipupdate.service` is started it fails with the above error message.
It took me a while to realize that I have to set `services.geoipupdate.enable = true;` as it was not in the example :)
