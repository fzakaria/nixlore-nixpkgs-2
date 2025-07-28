From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matrix entry from manual does not work due to nginx' add_header restrictions
Date: Mon, 28 Jul 2025 14:15:36 +0000
Message-ID: <128506.c3127442956@nixpkgs.nixlore.dev>
In-Reply-To: <128506@nixpkgs.nixlore.dev>
References: <128506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128506#issuecomment-3127442956
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this.
```
>> Problem: [add_header_redefinition] Nested "add_header" drops parent headers.
Description: "add_header" replaces ALL parent headers. See documentation: http://nginx.org/en/docs/http/ngx_http_headers_module.html#add_header
Additional info: https://github.com/yandex/gixy/blob/master/docs/en/plugins/addheaderredefinition.md
Reason: Parent headers "x-frame-options" was dropped in current level
```


I needed to drop the x-frame-options header for one location block. Thanks to @robx [example](https://github.com/NixOS/nixpkgs/issues/128506#issuecomment-1121130614) I was able to overwrite `writeNginxConfig` with the following overlay:
```nix
(final: prev: {
  writers = prev.writers // {
    writeNginxConfig =
      name: text:
      final.runCommandLocal name
        {
          inherit text;
          passAsFile = [ "text" ];
          nativeBuildInputs = [ final.gixy ];
        }
        ''
          # nginx-config-formatter has an error - https://github.com/1connect/nginx-config-formatter/issues/16
          awk -f ${final.writers.awkFormatNginx} "$textPath" | sed '/^\s*$/d' > $out
          gixy --add-header-redefinition-headers cache-control,x-content-type-options,x-xss-protection,content-security-policy $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
        '';
  };
})
```
