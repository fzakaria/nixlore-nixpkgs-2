From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.8.0
Date: Mon, 26 Oct 2026 22:03:07 +0000
Message-ID: <575637.c6428398811@nixpkgs.nixlore.dev>
In-Reply-To: <575637@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#issuecomment-6428398811
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026220307._xYep3C9ApR-IhyBzlKws5e9eVL_uMRfF28JE4KPjQs@z>

Thanks for looking this over!

> Would you like to also add a NixOS module?

Yeah I’ve been holding out for your river module before I do anymore work
on it.

On Mon, Oct 26, 2026 at 2:54 PM Yiyu Zhou ***@***.***> wrote:

> ***@***.**** requested changes on this pull request.
>
> Would you like to also add a NixOS module?
> ------------------------------
>
> In pkgs/by-name/ri/rill/package.nix
> <https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4382907982>:
>
> > @@ -0,0 +1,68 @@
> +{
> +  stdenv,
> +  fetchFromCodeberg,
> +  lib,
> +
> +  # nativeBuildInputs
>
> nit: remove redundant comments.
> ------------------------------
>
> In pkgs/by-name/ri/rill/package.nix
> <https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4382925605>:
>
> > +  # buildInputs
> +  wayland,
> +  wayland-protocols,
> +  wayland-scanner,
> +  libxkbcommon,
> +
> +  # passthru
> +  nix-update-script,
> +}:
> +let
> +  zig = zig_0_16;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "rill";
> +  version = "0.7.0";
> +
>
> You need to set strictDeps and ____structuredAttrs to true. Otherwise,
> the CI won't pass.
> ------------------------------
>
> In pkgs/by-name/ri/rill/package.nix
> <https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4382938969>:
>
> > +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
>
> ⬇️ Suggested change
>
> -  passthru = {
> -    updateScript = nix-update-script { };
> -  };
> +  passthru.updateScript = nix-update-script { };
>
> nit: flatten, since there won't likely be any thing added so we don't need
> to worry about not having clean diff.
> ------------------------------
>
> In pkgs/by-name/ri/rill/package.nix
> <https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4382941534>:
>
> > +  libxkbcommon,
> +
> +  # passthru
> +  nix-update-script,
> +}:
> +let
> +  zig = zig_0_16;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "rill";
> +  version = "0.7.0";
> +
> +  src = fetchFromCodeberg {
> +    owner = "lzj15";
> +    repo = "rill";
> +    rev = "${finalAttrs.version}";
>
> ⬇️ Suggested change
>
> -    rev = "${finalAttrs.version}";
> +    tag = "${finalAttrs.version}";
>
> ------------------------------
>
> In pkgs/by-name/ri/rill/package.nix
> <https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4382943289>:
>
> > +    wayland-scanner
> +  ];
> +
> +  buildInputs = [
> +    wayland
> +    wayland-protocols
> +    libxkbcommon
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    homepage = "https://codeberg.org/lzj15/rill";
> +    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.version}/CHANGELOG.md";
>
> ⬇️ Suggested change
>
> -    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.src.tag}/CHANGELOG.md";
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/575637?email_source=notifications&email_token=A3QHV6L4CBURQPQIADYURQT5V7BZRA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKNRVHE2TQMRYGM2KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#pullrequestreview-5659582834>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6MMNT5GLSNCVWKFU2T5V7BZRAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GU4TCMJRGIZTCOJQUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/A3QHV6NADUV7LFL2LZB47LL5V7BZRA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKNRVHE2TQMRYGM2KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KUZTPN52GK4S7NFXXG>
> and Android
> <https://github.com/notifications/mobile/android/A3QHV6MATC2L6OCVAQVG4EL5V7BZRA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKNRVHE2TQMRYGM2KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA>.
> Download it today!
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
