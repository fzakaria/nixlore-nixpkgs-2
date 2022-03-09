From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Wed, 09 Mar 2022 19:10:06 +0000
Message-ID: <106822.c1063264321@nixpkgs.nixlore.dev>
In-Reply-To: <106822@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#issuecomment-1063264321
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:
```
<http://open-music-kontrollers.ch/lv2/eteroj#cloak>
    [FAIL]  Plugin LV2_PATH
              failed to find ui:X11UI's label with LV2_PATH='/home/bart/.lv2:/home/bart/.nix-profile/lib/lv2:/run/current-system/sw/lib/lv2'
              seeAlso: <http://lv2plug.in/ns/extensions/ui#X11UI>
    [WARN]  Plugin Class
              type is just lv2:Plugin
              seeAlso: <http://lv2plug.in/ns/lv2core#Plugin>
    [FAIL]  Plugin Features
              lv2:[optional|required]Feature <http://lv2plug.in/ns/lv2core#hardRTCapable> not valid
              seeAlso: <http://lv2plug.in/ns/lv2core#Feature>
```
The rest of the packages are plugins.
You need a host, for example Ardour.

Or use this one-liner:
```zsh
flv2 () {
        lv2ls | fzf --query="$*" --no-sort --reverse --tiebreak=index --no-multi --preview "lv2info {}" --header "enter to run, alt-y to copy url" --bind "enter:execute:jalv.gtk {}" --bind 'alt-y:execute:echo {} | xclip'
}
```
