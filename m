From: "borg1622" <borg1622@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud service: erroneous extraOptions parsing/conversion
Date: Thu, 31 Aug 2023 09:57:21 +0000
Message-ID: <252445.c1700733454@nixpkgs.nixlore.dev>
In-Reply-To: <252445@nixpkgs.nixlore.dev>
References: <252445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252445#issuecomment-1700733454
X-GitHub-Login: borg1622
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we are talking past each other. :see_no_evil: 

The problem is that the resulting `config.php` expects PHP syntax and not Nix syntax.
But `extraConfig` treats the input as Nix syntax which leads to not intended PHP syntax. Thus Nextcloud cannot handle it.

> >   Whereas for example "OC\Preview\MP3" is converted to "OC\Preview\MP3"

> Is this an actual problem? AFAICS it's working fine.

No, it isn't. 
Regardless what you define in `services.nextcloud.extraConfig`, you won't get `OC\Preview\MP3` with single `\` in the Nextclouds `config.php`. Again, you will get either double `\\` or no backslashes at all.
`OC\Preview\MP3` is converted to `OCPreviewMP3`
and `OC\\Preview\\MP3` is converted to `OC\\Preview\\MP3`


>> The first issue can be circumvented by an unintuitive rewrite to "filelocking.enabled" = true;

> First of all again, this is how Nix works. When writing nginx config you also specify locations."/" rather than locations./ because / is the attribute name, but not a valid identifier. Same here.
> In fact, converting memcache.local to "memcache.local" is something I'd consider a very bad idea

We're talking about Nextclouds `config.php` interpreted by PHP. 
In this config file there are dotted object attribute names like `'memcache.local'` or `'filelocking.enabled'`. 
- **First:** Whereas Nix access attributes by `.`-syntax. PHP access object attributes by `->`-syntax. 
- **Second:** PHP treats all strings in single quotes `'string'` literally. That means dots inside the string are not evaluated. 

Let me try to clarify this example
| Nix extraOption expression | resulting `config.php` | accessed in PHP by |
|-|-|-|
| `'filelocking.enabled' = true;` | `'filelocking.enabled' => true, ` |  `$object->{'filelocking.enabled'} = true` |
| `filelocking.enabled = true;` | `'filelocking' => array (  'enabled' => true,  ),` |  `$object->filelocking['enabled'] = true` |

You see in PHP arrays and object attributes are not the same and **cannot** be used interchangeable.
PHP does **not** interpret `filelocking.enabled` as nested objects like `$object->filelocking->enabled = true`. 

**Possible solution approach**
I think `services.nextcloud.extraConfig` should not be parsed as JSON, instead it could be treated (by the Nextcloud module) as `attribute set of string` like in `services.nextcloud.phpOptions`.

But again, I'm not fluent in Nix. 
At present I can only point out issue. Because by abilities to solve this issues are limited.
