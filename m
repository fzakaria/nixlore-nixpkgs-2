From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Tue, 06 Jul 2021 14:16:02 +0000
Message-ID: <121711.c874799626@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#issuecomment-874799626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done.

Another worrying aspect is that both the config and the produced SVGs contain absolute store path of the preamble:

```json
  "preamble": "/nix/store/0g42vvrpxanilivh4292ky90scvs80z7-inkscape-with-extensions-1.1/share/inkscape/extensions/textext/default_packages.tex",
```
```xml
       ns5:preamble="/nix/store/0g42vvrpxanilivh4292ky90scvs80z7-inkscape-with-extensions-1.1/share/inkscape/extensions/textext/default_packages.tex"
```

Maybe we will need some code that resolves it to `default_packages.tex` on export and to the absolute path on import. And possibly upstream that.
