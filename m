From: "Freakmiko" <Freakmiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lemmy Caddy Config broken (does not serve static files)
Date: Tue, 08 Aug 2023 17:50:34 +0000
Message-ID: <247978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247978
X-GitHub-Login: Freakmiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to run a Lemmy instance with caddy enabled, the site is completely broken due to the caddy config not properly handling the requests to the static files for the lemmy-ui.

### Steps To Reproduce
On unstable nixpkgs as of today.
```
  services.lemmy = {
    enable = true;
    database.createLocally = true;
    settings = { hostname = "localhost"; };
    caddy.enable = true;
  };
```

### Expected behavior
The served lemmy site should not be broken. Calls such as  `http://localhost/static/undefined/js/client.js` should work.
The site works with `nginx.enable = true` as expected.

### Screenshots
This is what happens with the current caddy handling
![image](https://github.com/NixOS/nixpkgs/assets/2048635/98925909-2479-40ca-82c4-3864eaffa68c)

This is what should happen
![image](https://github.com/NixOS/nixpkgs/assets/2048635/64e9f773-12f9-48c4-9d30-980ba6e0629a)

### Additional context
I temporarily ""fixed"" this to produce the second screenshot by modifying the following line: https://github.com/NixOS/nixpkgs/blob/5a8e9243812ba528000995b294292d3b5e120947/nixos/modules/services/web-apps/lemmy.nix#L159
to 
```
handle_path /static/undefined/* {
```
However, I'm not sure if this is the proper fix for this.

### Notify maintainers
@happysalada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247978
