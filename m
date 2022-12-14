From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: allow `@chown` syscalls when using unix sockets
Date: Wed, 14 Dec 2022 13:00:12 +0000
Message-ID: <205865.c1351307092@nixpkgs.nixlore.dev>
In-Reply-To: <205865@nixpkgs.nixlore.dev>
References: <205865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205865#issuecomment-1351307092
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a test case for proxying via nginx to a socket but am failing to get grafana working. Any idea what I'm doing wrong?

> socket # [    8.744299] grafana-start[763]: logger=server t=2022-12-14T12:54:21.873863856Z level=error msg="Stopped background service" service=*api.HTTPServer reason="failed to change socket group id 60: chown /run/grafana/sock: operation not permitted"
> socket # [    8.745679] grafana-start[763]: logger=server t=2022-12-14T12:54:21.875258446Z level=error msg="Server shutdown" error="*api.HTTPServer run error: failed to change socket group id 60: chown /run/grafana/sock: operation not permitted"
> socket # [    8.746840] grafana-start[763]: *api.HTTPServer run error: failed to change socket group id 60: chown /run/grafana/sock: operation not permitted
> socket # [    8.751879] systemd[1]: grafana.service: Main process exited, code=exited, status=1/FAILURE
> socket # [    8.752422] systemd[1]: grafana.service: Failed with result 'exit-code'.
> socket # [    8.752938] systemd[1]: grafana.service: Consumed 1.082s CPU time, no IP traffic.
