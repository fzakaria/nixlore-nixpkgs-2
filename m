From: "maratbn" <maratbn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logic for configuring the WordPress service appears to be missing password-propagation to MySQL
Date: Wed, 02 Jun 2021 03:51:50 +0000
Message-ID: <125318.c852696782@nixpkgs.nixlore.dev>
In-Reply-To: <125318@nixpkgs.nixlore.dev>
References: <125318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125318#issuecomment-852696782
X-GitHub-Login: maratbn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To explain, I am experimenting spinning up a WordPress site with a Nix configuration, and got confused by the 'passwordFile' option.

Appreciate the tip, understand that the correct configuration is actually this:

...
...
services.wordpress."mysite.mymachine" = {
  database = {
    host = "localhost";
    name = "wordpress";
    socket = "/run/mysqld/mysqld.sock";
    createLocally = true;
  };
  virtualHost = {
    adminAddr = "admin@mymachine";
    serverAliases = [ "mysite.mymachine" ];
  };
};
...
...
