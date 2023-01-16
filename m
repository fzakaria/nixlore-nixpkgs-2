From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Mon, 16 Jan 2023 13:02:38 +0000
Message-ID: <210701.c1384023895@nixpkgs.nixlore.dev>
In-Reply-To: <210701@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#issuecomment-1384023895
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point @e1mo, `lib.boolToString` seems to fix it
```
  services.wordpress.sites."localhost" = {
    database = {
      createLocally = false;
      passwordFile = "/var/lib/wordpress/secret";
    };
    settings = {
      WP_DEFAULT_THEME = "twentytwentytwo";
      WP_DEBUG = true;
      WP_DEBUG_DISPLAY = true;
      WPLANG = "de_DE";
      AUTOMATIC_UPDATER_DISABLED = false;
      WP_POST_REVISIONS = 3;
      WP_ACCESSIBLE_HOSTS = [ "api.wordpress.org" "*.github.com" ];
      WP_SITEURL = "http://example.com/wordpress";
      UPLOADS = "blog/wp-content/uploads";
    };
  };
```
creates this config file
```
<?php
  $table_prefix  = 'wp_';

  require_once('/var/lib/wordpress/localhost/secret-keys.php');

  
  define('AUTOMATIC_UPDATER_DISABLED', false);
define('DB_CHARSET', 'utf8');
define('DB_HOST', 'localhost:3306');
define('DB_NAME', 'wordpress');
define('DB_PASSWORD', trim(file_get_contents('/var/lib/wordpress/secret')));
define('DB_USER', 'wordpress');
define('DISALLOW_FILE_EDIT', true);
define('UPLOADS', 'blog/wp-content/uploads');
define('WPLANG', 'de_DE');
define('WP_ACCESSIBLE_HOSTS', 'api.wordpress.org,*.github.com');
define('WP_DEBUG', true);
define('WP_DEBUG_DISPLAY', true);
define('WP_DEFAULT_THEME', 'twentytwentytwo');
define('WP_POST_REVISIONS', 3);
define('WP_SITEURL', 'http://example.com/wordpress');

  if ( !defined('ABSPATH') )
    define('ABSPATH', dirname(__FILE__) . '/');

  require_once(ABSPATH . 'wp-settings.php');
?>
```
Looks good for me now :) Thank you for helping out
