From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 78.9.0 -> 78.9.1 [Moderate security fixes]
Date: Fri, 09 Apr 2021 09:48:09 +0000
Message-ID: <118889.c816564460@nixpkgs.nixlore.dev>
In-Reply-To: <118889@nixpkgs.nixlore.dev>
References: <118889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118889#issuecomment-816564460
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118889` at 45754ad6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- thunderbird (thunderbird-78)

  1 package built successfully:

- thunderbird-bin (thunderbird-bin-78)

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/mailreaders/thunderbird/default.nix:105:3:
```
    |
105 |   buildInputs = [
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mailreaders/thunderbird/default.nix:153:5:
```
    |
153 |     ./no-buildconfig.patch
    |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/mailreaders/thunderbird/default.nix:10:3:
```
   |
10 | , fetchpatch
   |   ^
```
