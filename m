From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Tue, 17 Jan 2023 18:46:15 +0000
Message-ID: <210701.c1385873906@nixpkgs.nixlore.dev>
In-Reply-To: <210701@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#issuecomment-1385873906
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good overall, thank you :) As one additional thought: could we possibly go without the `extraConfig` option? The WordPress docs list the `@ini_set` only as a fallback for when one can't edit the `php.ini`. Something like #209253 could be of help here, but that could very well be another PR.

Not sure about this, could be discussed in an additional PR or issue.
There might still some cases to use this, for example to enable plugins via the `extraConfig`
```
extraConfig = ''
  if ( !defined('ABSPATH') )
    define('ABSPATH', dirname(__FILE__) . '/');
  require_once(ABSPATH . 'wp-settings.php');
  require_once ABSPATH . 'wp-admin/includes/plugin.php';
  activate_plugin( 'akismet/akismet.php' );
'';
```
