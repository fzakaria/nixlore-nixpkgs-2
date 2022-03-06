From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sun, 06 Mar 2022 13:53:28 +0000
Message-ID: <162063.c1059966842@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1059966842
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config:
```
  services.logrotate = {
    settings = {
      nginx = lib.mkIf config.services.nginx.enable {
        olddir = "old_logs";
        createolddir = "0750 ${config.services.nginx.user} ${config.services.nginx.group}";
      };
    };
  };

```

Error:
```
"/var/log/nginx/*.log" {
  compress
  createolddir 0750 nginx nginx
  delaycompress
  weekly
  olddir old_logs
  postrotate
    [ ! -f /var/run/nginx/nginx.pid ] || kill -USR1 `cat /var/run/nginx/nginx.pid`
  endscript
  rotate 26
  su nixbld nixbld
}
error: /tmp/logrotate.conf:36 unknown user 'nginx'
error: found error in "/var/log/nginx/*.log" , skipping
error: builder for '/nix/store/ggv0ailjx6qbf9phsq99p5aikr3vin7f-logrotate.conf.drv' failed with exit code 1;
       last 10 log lines:
       >   weekly
       >   olddir old_logs
       >   postrotate
       >     [ ! -f /var/run/nginx/nginx.pid ] || kill -USR1 `cat /var/run/nginx/nginx.pid`
       >   endscript
       >   rotate 26
       >   su nixbld nixbld
       > }
       > error: /tmp/logrotate.conf:36 unknown user 'nginx'
       > error: found error in "/var/log/nginx/*.log" , skipping
       For full logs, run 'nix log /nix/store/ggv0ailjx6qbf9phsq99p5aikr3vin7f-logrotate.conf.drv'.

```
