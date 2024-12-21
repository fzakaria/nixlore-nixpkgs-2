From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: turboprint
Date: Sat, 21 Dec 2024 16:04:22 +0000
Message-ID: <109614.c2558160664@nixpkgs.nixlore.dev>
In-Reply-To: <109614@nixpkgs.nixlore.dev>
References: <109614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109614#issuecomment-2558160664
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried writing a flake for this, but its still not quite right yet, maybe someone here can help

```nix
{
  description = "Turboprint";

  # Nixpkgs / NixOS version to use.
  inputs.nixpkgs.url = "nixpkgs/nixos-24.05";

  outputs = { self, nixpkgs }: {
    defaultPackage.x86_64-linux = 
	with import nixpkgs { system = "x86_64-linux"; };
	stdenv.mkDerivation rec {
		pname = "turboprint";
                version = "2.57-1";
		src = fetchurl {
			url = "https://www.zedonet.com/download/tp2/turboprint-${version}.x86_64.rpm";
			hash = "sha256-vluEWmgJcSSqAKLjG3Ony3yCRSEDKWXw9SWZsuX0ii8=";
		};
		dontUnpack = true;	
                nativeBuildInputs = [
			rpm
			cpio
			autoPatchelfHook
			makeWrapper
		];
                buildInputs = [
			gtk2
			gimp
		]; 
		installPhase = ''
                        runHook preInstall
			pwd
			mkdir -p $out
			cd $out
			rpm2cpio ${src} | cpio -imdv
			mv $out/usr/bin $out/bin
			mv $out/usr/share $out/share
			mv $out/usr/lib $out/lib
			rm -rf $out/usr
			rm $out/lib/turboprint/gnomeapplet/tpgnomeapplet
			wrapProgram $out/bin/turboprint
                        runHook postInstall
		'';
		meta = with lib; {
			homepage = "https://turboprint.info";
			description = "Turbo Print Drivers for High End Printers";
			platforms = platforms.linux;
		};
	};
	
    nixosModules.default = { config, lib, ... }: {
	options.services.turboprint.enable = lib.mkEnableOption "Enable Turboprint Daemon";

	config = lib.mkIf config.services.turboprint.enable {
		environment.etc."turboprint/system.cfg".text = ''
			TPBIN_BROWSER=firefox
			TPFILE_PRINTCAP=/etc/printcap
			TPPATH_CONFIG=/etc/turboprint
			TPPATH_SHARE=${self.defaultPackage.x86_64-linux}/share/turboprint
			TPPATH_SPOOL=/var/spool/lpd
			TPPATH_BIN=${self.defaultPackage.x86_64-linux}/bin
			TPPATH_FILTERS=${self.defaultPackage.x86_64-linux}/lib/turboprint
			TPPATH_DOC=${self.defaultPackage.x86_64-linux}/share/doc/turboprint
			TPPATH_LOG=/var/log
			TPPATH_VAR=/var/spool
			TPPATH_TEMP=/tmp
			TPPATH_MAN=${self.defaultPackage.x86_64-linux}/share/man
			TPPATH_CUPSDRIVER=/usr/share/cups/model
			TPPATH_CUPSSETTINGS=/etc/cups/ppd
			TPPATH_CUPSLIB=/usr/lib/cups
			TPPATH_CUPSLIB64=/usr/lib64/cups
			TPOWN_SPOOLDIR=lp
			TPMOD_SPOOLDIR=0755
			TPOWN_SPOOLFILE=lp
			TPMOD_SPOOLFILE=0640
			TPDAEMON_START=1
			TPDAEMON_USER=lp
			TPDAEMON_GROUP=lp
			TPDAEMON_PORT=5552
			TPDAEMON_SERVER=1
			TPUSE_GSZEDO=1
			TPCONVERT_PDF=0
		'';

		systemd.services.turboprint = {
			wantedBy = [ "multi-user.target" ];
			serviceConfig = {
				Restart = "always";
				WorkingDirectory = "/var/lib/turboprint";
				ExecStart = "${self.defaultPackage.x86_64-linux}/bin/tprintdaemon";
			};
		};
	};
    };
  };
}
```

The biggest issues I'm finding are that turboprint seems to want things to be in hard coded /usr/share/turboprint for example, despite the change in system.cfg (it doesn't seem to take effect from what I can tell)
