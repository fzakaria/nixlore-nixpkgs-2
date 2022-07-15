From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix broken seafile
Date: Fri, 15 Jul 2022 16:53:06 +0000
Message-ID: <178873.c1185724870@nixpkgs.nixlore.dev>
In-Reply-To: <178873@nixpkgs.nixlore.dev>
References: <178873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178873#issuecomment-1185724870
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fails with
```
client1: must succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password >&2
client1 # Traceback (most recent call last):
client1 #   File "/nix/store/9a3w5y8bhzybgy9vn0wpjnpns24bfm95-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 1005, in <module>
client1 #     main()
client1 #   File "/nix/store/9a3w5y8bhzybgy9vn0wpjnpns24bfm95-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 1001, in main
client1 #     args.func(args)
client1 #   File "/nix/store/9a3w5y8bhzybgy9vn0wpjnpns24bfm95-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 434, in seaf_list_remote
client1 #     token = get_token(url, username, password, tfa, conf_dir)
client1 #   File "/nix/store/9a3w5y8bhzybgy9vn0wpjnpns24bfm95-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 302, in get_token
client1 #     token_json = urlopen("%s/api2/auth-token/" % url, data=data, headers=headers)
client1 #   File "/nix/store/9a3w5y8bhzybgy9vn0wpjnpns24bfm95-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 235, in urlopen
client1 #     resp = urllib.request.urlopen(req)
client1 #   File "/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/urllib/request.py", line 216, in urlopen
client1 #     return opener.open(url, data, timeout)
client1 #   File "/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/urllib/request.py", line 525, in open
client1 #     response = meth(req, response)
client1 #   File "/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/urllib/request.py", line 634, in http_response
client1 #     response = self.parent.error(
client1 #   File "/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/urllib/request.py", line 563, in error
client1 #     return self._call_chain(*args)
client1 #   File "/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/urllib/request.py", line 496, in _call_chain
client1 #     result = func(*args)
client1 #   File "/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/urllib/request.py", line 643, in http_error_default
client1 #     raise HTTPError(req.full_url, code, msg, hdrs, fp)
client1 # urllib.error.HTTPError: HTTP Error 400: Bad Request
```
