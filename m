From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice 7.3.6.2 & 7.4.2.4 *.desktop files have incorrect binary names in Exec command
Date: Mon, 24 Oct 2022 01:58:39 +0000
Message-ID: <196981.c1288303339@nixpkgs.nixlore.dev>
In-Reply-To: <196981@nixpkgs.nixlore.dev>
References: <196981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196981#issuecomment-1288303339
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround until the fix hits a channel:

```nix
{
  environment.systemPackages = [
    (pkgs.resholve.writeScriptBin "libreoffice7.4"
    {
      interpreter = lib.getExe pkgs.bash;
      inputs = [ pkgs.libreoffice-qt ];
      execer = [ "cannot:${pkgs.libreoffice-qt}/bin/libreoffice" ];
    }
    ''
      set -eEuo pipefail

      exec libreoffice "$@"
    '')
  ];
}
```

You can of course also use `runCommand` or one of the many other script helpers to do this.
