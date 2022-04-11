From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] paperless-ngx: init at 1.6.0, update NixOS service
Date: Mon, 11 Apr 2022 21:36:14 +0000
Message-ID: <168288.rc847755755@nixpkgs.nixlore.dev>
In-Reply-To: <168288.rc847712892@nixpkgs.nixlore.dev>
References: <168288@nixpkgs.nixlore.dev> <168288.rc847712892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168288#discussion_r847755755
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -43,30 +33,16 @@ let
> [...]
> -
>    format = "other";
>  
> -  # Make bind address configurable
> -  postPatch = ''
> -    substituteInPlace gunicorn.conf.py --replace "bind = '0.0.0.0:8000'" ""
> -  '';
> -

Sorry for not explaining this.
Yes, I've removed it because it's not needed (and maybe never was).
You can see that in the NixOS test `paperless.port` is correctly bound, although env var `PAPERLESS_PORT` is never set by the service. This proves that `GUNICORN_CMD_ARGS` overrides the `bind` var in `gunicorn.conf.py`.

You can also check that only localhost is bound, like so:
```bash
config='{
  containers.tmp = {
    extra.addressPrefix = "10.30.0";
    config.services.paperless.enable = true;
  };
}'
# Requires extra-container 0.9
extra-container shell --nixpkgs-path /path/to/nixpkgs -E "$config" --run bash -c 'sleep 1; c netstat -nltp'
# Proto Recv-Q Send-Q Local Address           Foreign Address         State       PID/Program name    
# tcp        0      0 127.0.0.1:28981         0.0.0.0:*               LISTEN      422/python3.9       
#                     ^^^^^^^^^
```
