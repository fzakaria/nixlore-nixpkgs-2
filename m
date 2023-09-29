From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postman throws OpenSSL error
Date: Fri, 29 Sep 2023 09:35:12 +0000
Message-ID: <258007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258007
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When sending API requests, Postman throws the following error in the console:
```
Error: write EPROTO 60610599165384:error:100000f7:SSL routines:OPENSSL_internal:WRONG_VERSION_NUMBER:../../../../src/third_party/boringssl/src/ssl/tls_record.cc:242:
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run postman
2. Send an API request
3. Check console for descriptive error

### Expected behavior
The API call occurs and returns the data

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/43472218/977d27d3-d20f-4720-96fe-6ef66e34385d)
![image](https://github.com/NixOS/nixpkgs/assets/43472218/736fc371-74cb-4d2e-b456-aff2b22d2c31)

### Additional context
Although I could not confirm this yet, but it might have occurred after adding OpenSSL as a build dependency in [this PR](https://github.com/NixOS/nixpkgs/pull/257123). As the comment in commit suggests, it is unknown which version of OpenSSL expects and that's precisely what the error I got says.

### Notify maintainers
We meet again, @johnrichardrinehart

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m" - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20230925.6500b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258007
