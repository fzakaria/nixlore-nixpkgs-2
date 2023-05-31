From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pixelfed nixos module can't serve images
Date: Wed, 31 May 2023 07:58:37 +0000
Message-ID: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Pixelfed nixos module results in a configuration where the web server is unable to read the uploaded user images.

- Media files are uploaded as the pixelfed user, with file mode 0700
- Nginx is then unable to serve those files - e.g
  ```
  May 31 08:47:57 pixelfed nginx[456]: 2023/05/31 08:47:57 [crit] 456#456: *123 stat() "/nix/store/7bm468m2n4f0pljngwv6ad58283m6l6a-pixelfed-pixelfed/public/storage/m/_v2/568711314458775553/c537ce87c-f5971d/SQE7yPyNuyOo/K3yL7HIA4HazNkCmvJENwANOay7klGFqM6SJFUnZ.jpg" failed (13: Permission denied), client: 192.168.101.2, server: <snip>, request: "GET /storage/m/_v2/568711314458775553/c537ce87c-f5971d/SQE7yPyNuyOo/K3yL7HIA4HazNkCmvJENwANOay7klGFqM6SJFUnZ.jpg HTTP/1.1", host: "<snip>"
  ```
- This comes up in issues on the pixelfed repo, e.g https://github.com/pixelfed/pixelfed/issues/3801 - the common solution seems to be to run the pixelfed php fpm and the web server as the same user.

I am running Pixelfed in a nixos container, but I don't think this should affect anything?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure a pixelfed instance
2. Upload a post
3. Try to view that post (federated or locally)

### Notify maintainers

@RaitoBezarius

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235147
