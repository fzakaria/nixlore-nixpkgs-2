From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: serve the status page on localhost servers
Date: Sat, 15 Jul 2023 19:52:26 +0000
Message-ID: <228669.c1636873457@nixpkgs.nixlore.dev>
In-Reply-To: <228669@nixpkgs.nixlore.dev>
References: <228669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228669#issuecomment-1636873457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always receive a 401 despite not having auth_basic configured on this location or a higher one
```
 ➜ curl http://localhost/nginx_status
<html>
<head><title>401 Authorization Required</title></head>
<body>
<center><h1>401 Authorization Required</h1></center>
<hr><center>nginx</center>
</body>
</html>
```
edit: found the problem: I had another location which listened on 127.0.0.1:80 and always overwrote the dashboard.
