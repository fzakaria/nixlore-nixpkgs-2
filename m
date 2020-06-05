From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WeeChat scripts not found
Date: Fri, 05 Jun 2020 07:56:21 +0000
Message-ID: <89499.c639321467@nixpkgs.nixlore.dev>
In-Reply-To: <89499@nixpkgs.nixlore.dev>
References: <89499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89499#issuecomment-639321467
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other scripts (including wee-slack) patch themselves to insert their dependencies into the script environment:

https://github.com/NixOS/nixpkgs/blob/fb6c3cee64826494973fdf4eb362eecac3fd8a11/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix#L15-L21

https://github.com/NixOS/nixpkgs/blob/fb6c3cee64826494973fdf4eb362eecac3fd8a11/pkgs/applications/networking/irc/weechat/scripts/wee-slack/libpath.patch#L8-L10

weechat-matrix currently does not, and thus the propagatedBuildInputs (which include Logbook) are not actually propagated.

Pending a proper fix (ideally without patching), you can do this:

```nix
{ weechat, weechat-matrix }: 
weechat.override {
  configure = {availablePlugins, ...}: {
    # this part instructs weechat to load the script, but does not bring its dependencies
    scripts = [ weechat-matrix ];
    plugins = [
      # the dependencies are propagated here
      (availablePlugins.python.withPackages (_: [ weechat-matrix ]))
    ];
  };
}
```
