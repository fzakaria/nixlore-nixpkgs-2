From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Sat, 08 Jan 2022 04:53:41 +0000
Message-ID: <152160.c1007885953@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#issuecomment-1007885953
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It tries to fetch files from the frontend, so it requires a complete reverse proxying setup. Stay tuned.

Visible after setting `FUNKWHALE_HOSTNAME` to `localhost`, so I could evade the dns lookup.

```pytb
 2022-01-08 04:50:38,924 django.request ERROR    Internal Server Error: /
 Traceback (most recent call last):
   File "/nix/store/fz0d0nq9x3ng0d9r6jm8spdzq1iy631v-python3.9-Django-3.2.9/lib/python3.9/site-packages/django/core/handlers/exception.py", line 47, in inner
     response = get_response(request)
   File "/nix/store/g856rbdpppa0wjw96p3b833azpa98pqz-funkwhale-1.2.0/lib/funkwhale/funkwhale_api/common/middleware.py", line 239, in __call__
     return serve_spa(request)
   File "/nix/store/g856rbdpppa0wjw96p3b833azpa98pqz-funkwhale-1.2.0/lib/funkwhale/funkwhale_api/common/middleware.py", line 38, in serve_spa
     html = get_spa_html(settings.FUNKWHALE_SPA_HTML_ROOT)
   File "/nix/store/g856rbdpppa0wjw96p3b833azpa98pqz-funkwhale-1.2.0/lib/funkwhale/funkwhale_api/common/middleware.py", line 112, in get_spa_html
     return get_spa_file(spa_url, "index.html")
   File "/nix/store/g856rbdpppa0wjw96p3b833azpa98pqz-funkwhale-1.2.0/lib/funkwhale/funkwhale_api/common/middleware.py", line 130, in get_spa_file
     response.raise_for_status()
   File "/nix/store/47w9wdpsz6arsd5zf7sic5d4sj7y5gkr-python3.9-requests-2.26.0/lib/python3.9/site-packages/requests/models.py", line 953, in raise_for_status
     raise HTTPError(http_error_msg, response=self)
 requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://localhost/front/index.html
 ```
