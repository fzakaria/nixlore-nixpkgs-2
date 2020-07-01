From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Wed, 01 Jul 2020 10:51:52 +0000
Message-ID: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia 1.5 is out, see: https://docs.julialang.org/en/v1/NEWS/ and we don't have it packaged. More over, see how `all-packages.nix` defines our other Julias:

https://github.com/NixOS/nixpkgs/blob/fdfa609ae995e3bbf1f36a4850910ad116ff221d/pkgs/top-level/all-packages.nix#L8935-L8956

Several issues: `julia` is pointing to a TLS version which is old IMO. Certainly there are breaking changes seen in [their NEWS pages](https://docs.julialang.org/en/v1.1/NEWS/#Deprecated-or-removed-1), but since Nixpkgs is a somewhat rolling release distro, are we going to keep these older versions and default to them for ever? I've once tried to reach for the community to hear if there's a strict policy regarding such scenarios, but [I think the answer is no](https://discourse.nixos.org/t/nixpkgs-policy-regarding-libraries-available-in-multiple-versions/7026)

Anyway, I'd like to propose a change that will keep only the LTS version and the latest - currently 1.4, and perhaps make the attribute `julia`, point to the latest.

Any thoughts from maintainers or users?

cc @raskin @rob @garrison

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91930
