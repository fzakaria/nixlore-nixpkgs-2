From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 15 Oct 2021 04:03:37 +0000
Message-ID: <133984.rc729508766@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.42da4f78d8b6@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.42da4f78d8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r729508766
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -94,105 +138,1212 @@ in
> [...]
> +              for users in this group.
> +            '';
> +            type = types.str;
> +            default = "postfix";
> +          };
> +        };
> +
> +        options."man.sr.ht" = commonServiceSettings "man" // {

I had settings."man.sr.ht".origin defined which caused problems for as meta was doing API discovery. Removing it or setting settings."man.sr.ht".api-origin to something invalid also cleared the problem. The logic in `metasrht/blueprints/oauth2.py` ignores a connection error, but otherwise fails quite hard if the JSON it not valid.


```
Oct 14 23:55:07 tomberek gunicorn[4148550]:     app = MetaApp()
Oct 14 23:55:07 tomberek gunicorn[4148550]:   File "/nix/store/1dpacwi994h4ns2qh8hwg1xnqxppkksk-python3-3.9.6-env/lib/pyth>
Oct 14 23:55:07 tomberek gunicorn[4148550]:     from metasrht.blueprints.oauth2 import oauth2
Oct 14 23:55:07 tomberek gunicorn[4148550]:   File "/nix/store/1dpacwi994h4ns2qh8hwg1xnqxppkksk-python3-3.9.6-env/lib/pyth>
Oct 14 23:55:07 tomberek gunicorn[4148550]:     "scopes": r.json()["scopes"],
Oct 14 23:55:07 tomberek gunicorn[4148550]:   File "/nix/store/1dpacwi994h4ns2qh8hwg1xnqxppkksk-python3-3.9.6-env/lib/pyth>
Oct 14 23:55:07 tomberek gunicorn[4148550]:     return complexjson.loads(self.text, **kwargs)
Oct 14 23:55:07 tomberek gunicorn[4148550]:   File "/nix/store/81lwy2hfqj4c1943b1x8a0qsivjhdhw9-python3-3.9.6/lib/python3.>
Oct 14 23:55:07 tomberek gunicorn[4148550]:     return _default_decoder.decode(s)
Oct 14 23:55:07 tomberek gunicorn[4148550]:   File "/nix/store/81lwy2hfqj4c1943b1x8a0qsivjhdhw9-python3-3.9.6/lib/python3.>
Oct 14 23:55:07 tomberek gunicorn[4148550]:     obj, end = self.raw_decode(s, idx=_w(s, 0).end())
Oct 14 23:55:07 tomberek gunicorn[4148550]:   File "/nix/store/81lwy2hfqj4c1943b1x8a0qsivjhdhw9-python3-3.9.6/lib/python3.>
Oct 14 23:55:07 tomberek gunicorn[4148550]:     raise JSONDecodeError("Expecting value", s, err.value) from None
Oct 14 23:55:07 tomberek gunicorn[4148550]: json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
Oct 14 23:55:07 tomberek gunicorn[4148550]: [2021-10-14 23:55:07 -0400] [4148550] [INFO] Worker exiting (pid: 4148550)
Oct 14 23:55:07 tomberek gunicorn[4148550]: Discovering APIs...
Oct 14 23:55:07 tomberek gunicorn[4148550]: Found man.sr.ht
Oct 14 23:55:07 tomberek gunicorn[4148520]: [2021-10-14 23:55:07 -0400] [4148520] [INFO] Shutting down: Master
Oct 14 23:55:07 tomberek gunicorn[4148520]: [2021-10-14 23:55:07 -0400] [4148520] [INFO] Reason: Worker failed to boot.
Oct 14 23:55:07 tomberek systemd[1]: metasrht.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
Oct 14 23:55:07 tomberek systemd[1]: metasrht.service: Failed with result 'exit-code'.
Oct 14 23:55:07 tomberek systemd[1]: metasrht.service: Consumed 3.398s CPU time, received 16.8K IP traffic, sent 3.4K IP t>
Oct 14 23:55:07 tomberek systemd[1]: metasrht.service: Scheduled restart job, restart counter is at 226.
```
