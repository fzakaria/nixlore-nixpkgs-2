From: "jqqqqqqqqqq" <jqqqqqqqqqq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add default listen port options
Date: Tue, 15 Nov 2022 15:14:51 +0000
Message-ID: <198529.c1315455185@nixpkgs.nixlore.dev>
In-Reply-To: <198529@nixpkgs.nixlore.dev>
References: <198529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198529#issuecomment-1315455185
X-GitHub-Login: jqqqqqqqqqq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR seems to be broken.
> 
> ```
> [ERROR] Failed to complete requested operation - Last 1 lines of logs:
> [ERROR]  failure) Child process exited with error code: 1
> [ERROR] Failed to evaluate chaos.delroth.net - Last 12 lines of logs:
> [ERROR]  created)
> [ERROR]    state) Running
> [ERROR]   stderr) error: cannot coerce an integer to a string
> [ERROR]   stderr)
> [ERROR]   stderr)        at /home/delroth/work/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix:201:18:
> [ERROR]   stderr)
> [ERROR]   stderr)           200|         server {
> [ERROR]   stderr)           201|           listen ${cfg.defaultHTTPListenPort};
> [ERROR]   stderr)              |                  ^
> [ERROR]   stderr)           202|           ${optionalString enableIPv6 "listen [::]:${cfg.defaultHTTPListenPort};" }
> [ERROR]   stderr) (use '--show-trace' to show detailed location information)
> [ERROR]  failure) Child process exited with error code: 1
> ```

Looks like missing two `toString`. 
#201329
