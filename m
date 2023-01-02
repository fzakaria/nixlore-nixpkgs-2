From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx + acme: too strict assertion
Date: Mon, 02 Jan 2023 20:37:46 +0000
Message-ID: <208802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208802
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since b52607f43b11319edb716d65bbecbfdbf2f5b92b NixOS asserts that LE certificates are either owned by `nginx` group or that `nginx` is a member of `acme` group (and similarly for other webservers). This works fine with the default configuration, but fail when you manage your certificate permissions manually. I personally want to limit process' access to certificates of domains it is actually serving, so I do
```nix
certs."${services_domain}" = {
  postRun = ''
    '${pkgs.acl}'/bin/setfacl -m u:nginx:rx .
    '${pkgs.acl}'/bin/setfacl -m u:nginx:r {fullchain,key,chain}.pem
  '';
};
```
This approach allows me to limit nginx's access to `services_domain` only and prevent it from reading other domains (e. g. those used for mail only). The new assertion however fails to see it and stops the build.

Can we change this assertion to a warning only?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure acme with the code snippet above
2. Use `services_domain` for a website with nginx.
3. Rebuild

### Expected behavior
No error

### Notify maintainers

@winterqt

A could not determine the maintainers of the module, so I ping the maintainers of nginx package: @thoughtpolice @7c6f434c @fpletz @globin @ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208802
