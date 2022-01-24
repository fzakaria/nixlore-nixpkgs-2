From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Miniflux: PostgreSQL server is forced to be local
Date: Mon, 24 Jan 2022 20:53:09 +0000
Message-ID: <108386.c1020536547@nixpkgs.nixlore.dev>
In-Reply-To: <108386@nixpkgs.nixlore.dev>
References: <108386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108386#issuecomment-1020536547
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion the miniflux service is so simple that if you need something more custom like custom db setup you are better off declaring the systemd service yourself:
```
    systemd.services.miniflux = {
      wantedBy = [ "multi-user.target" ];

      serviceConfig = {
        ExecStart = "${pkgs.miniflux}/bin/miniflux";
        User = "something"
        EnvironmentFile = "/path/to/config";
       };
};
```
with exactly the dependencies (on network.target, or something else) that fit your situation.
