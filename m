From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package/module request: tandoor recipes
Date: Wed, 16 Feb 2022 10:27:22 +0000
Message-ID: <145244.c1041337857@nixpkgs.nixlore.dev>
In-Reply-To: <145244@nixpkgs.nixlore.dev>
References: <145244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145244#issuecomment-1041337857
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround I use something like this:
```nix
{
  virtualisation.oci-containers.containers."tandoor-web" = {
    image = "vabene1111/recipes";
    environment = {
      "SECRET_KEY" = "super_secret";
      "DB_ENGINE" = "django.db.backends.postgresql";
      "POSTGRES_HOST" = "192.168.1.101";
      "POSTGRES_PORT" = "5432";
      "POSTGRES_USER" = "tandoor";
      "POSTGRES_PASSWORD" = "YOUR_POSTGRES_SECRET_KEY";
      "POSTGRES_DB" = "tandoor";
    };
    ports = [ "5080:8080" ];
    volumes = [
      "/home/delegator/tandoor/staticfiles:/opt/recipes/staticfiles"
      "/home/delegator/tandoor/mediafiles:/opt/recipes/mediafiles"
    ];
  };

  networking.firewall.allowedTCPPorts = [
    5080
  ];
}
```
