From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.influxdb-client: 1.21.0 -> 1.23.0
Date: Sun, 31 Oct 2021 14:13:46 +0000
Message-ID: <143753.c955708567@nixpkgs.nixlore.dev>
In-Reply-To: <143753@nixpkgs.nixlore.dev>
References: <143753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143753#issuecomment-955708567
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging the stack trace this could be a regression in the client itself:
```
/nix/store/wkxjgf315j4z0cywlh48libh5jp391i6-python3.9-influxdb-client-1.23.0/lib/python3.9/site-packages/influxdb_client/rest.py:360: in __init__
    super().__init__(response=http_resp)
        __class__  = <class 'influxdb_client.rest.ApiException'>
        http_resp  = None
        reason     = None
        self       = ApiException()
        status     = None
/nix/store/wkxjgf315j4z0cywlh48libh5jp391i6-python3.9-influxdb-client-1.23.0/lib/python3.9/site-packages/influxdb_client/client/exceptions.py:16: in __init__
    self.message = self._get_message(response)
        __class__  = <class 'influxdb_client.client.exceptions.InfluxDBError'>
        response   = None
        self       = ApiException()
/nix/store/wkxjgf315j4z0cywlh48libh5jp391i6-python3.9-influxdb-client-1.23.0/lib/python3.9/site-packages/influxdb_client/client/exceptions.py:22: in _get_message
    if response.data:
E   AttributeError: 'NoneType' object has no attribute 'data'
        response   = None
        self       = ApiException()
```
