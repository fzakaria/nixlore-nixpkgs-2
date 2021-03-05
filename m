From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx is not serving files
Date: Fri, 05 Mar 2021 20:11:01 +0000
Message-ID: <115208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115208
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug / To Reproduce**

At 891f607d5301d6730cb1f9dcf3618bcb1ab7f10e.

With this configuration:

```nix
{ config, pkgs, ... }:
{
  services.nginx.virtualHosts = {
    localhost = {
       listen = [
         {
           addr = "localhost";
           port = 5000;
         }
       ];
       locations."/" = {
         root = "/some/path";
         index = "posts.html index.htm";
         extraConfig = "error_page 404 = /404.html;";
       };
    };
  };
  services.nginx.user = "mark"; # Replace accordingly, I just use my normal user
  services.nginx.enable = true;
  services.nginx.logError = "/var/log/nginx/error.log debug";
}
```

With `/some/path` permissions set to 755, with `posts.html` existing and also set to 755, with every file and the folder owned by the user specified in `services.nginx.user`. Nginx fails to serve the file:

```
2021/03/04 22:26:21 [error] 29456#29456: *3 "/some/path/posts.html" is forbidden (13: Permission denied), client: 127.0.0.1, server: localhost, request: "GET / HTTP/1.1", host: "127.0.0.1:5000"
2021/03/04 22:26:21 [error] 29456#29456: *3 open() "/some/path/favicon.ico" failed (13: Permission denied), client: 127.0.0.1, server: localhost, request: "GET /favicon.ico HTTP/1.1", host: "127.0.0.1:5000", referrer: "http://127.0.0.1:5000/"
```

In a browser one can see `403 Forbidden`.

Now, you might be thinking, "So, what? the solution is probably simple and has nothing to do with Nixpkgs." The thing is, this exact configuration totally used to work before. I think the switch to 891f607d5301d6730cb1f9dcf3618bcb1ab7f10e broke it, but it's been a while since I checked this local server. Online, one can find answers related to SELinux, but SELinux, as far as I can tell, is not a thing (yet?) on NixOS, so those explanations do not apply.

**Expected behavior**

It would be nice if Nginx worked.

**Screenshots**

![403 Forbidden](https://user-images.githubusercontent.com/8165792/110168088-f887ac80-7df6-11eb-9e8a-26d5505da1bf.png)

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.92, NixOS, 21.03.git.891f607d530 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - nixpkgs: `/home/mark/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115208
