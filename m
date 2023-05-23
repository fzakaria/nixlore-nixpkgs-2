From: "SeineEloquenz" <SeineEloquenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative user profile pictures
Date: Tue, 23 May 2023 11:13:49 +0000
Message-ID: <163080.c1559084997@nixpkgs.nixlore.dev>
In-Reply-To: <163080@nixpkgs.nixlore.dev>
References: <163080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163080#issuecomment-1559084997
X-GitHub-Login: SeineEloquenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used @litchipi's code to make a module suitable for multi-user installs. I thought I'd share it so it might help others.
It adds an option `users.users.<name>.icon` where we can provide a path to an image file that is to be used:
```
{ lib, config, ...}:

let
  userOptions = with lib; {
    options.icon = mkOption { type = types.nullOr types.path; default = null; };
  };

  mkGdmUserConf = icon: ''
    [User]
    Session=
    XSession=
    Icon=${icon}
    SystemAccount=false
  '';

  userList = with lib; filter (entry: entry.icon != null) (mapAttrsToList (name: value: { inherit name; icon = value.icon; }) config.users.users);

  mkBootCommand = entry: "echo -e '${mkGdmUserConf entry.icon}' > /var/lib/AccountsService/users/${entry.name}\n";

  bootCommands = map mkBootCommand userList;
in

{
  options = {
    users.users = with lib; with types; mkOption {
      type = attrsOf (submodule userOptions);
    };
  };

  config = lib.mkIf config.services.xserver.displayManager.gdm.enable {
    boot.postBootCommands = with lib; strings.concatStrings bootCommands;
  };
}
```
