From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.fakeredis` is currently broken
Date: Wed, 26 Jan 2022 05:34:20 +0000
Message-ID: <156815.c1021883138@nixpkgs.nixlore.dev>
In-Reply-To: <156815@nixpkgs.nixlore.dev>
References: <156815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156815#issuecomment-1021883138
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried patching around the issue with
```nix
  patchPhase = ''
    substituteInPlace setup.cfg --replace "redis<4.1.0" "redis"
  '';
```
but that gives me a test failure:
```
self = FakeStrictRedis<ConnectionPool<FakeConnection<server=<fakeredis._server.FakeServer object at 0x7ffff50060d0>,db=0>>>
connection = FakeConnection<server=<fakeredis._server.FakeServer object at 0x7ffff50060d0>,db=0>
command_name = 'DUMP', options = {'NEVER_DECODE': []}

    def parse_response(self, connection, command_name, **options):
        "Parses a response from the Redis server"
        try:
            if NEVER_DECODE in options:
>               response = connection.read_response(disable_decoding=True)
E               TypeError: read_response() got an unexpected keyword argument 'disable_decoding'

/nix/store/lz2jbzq4yaas58x3m8y83nxik37xp73z-python3.9-redis-4.1.0/lib/python3.9/site-packages/redis/client.py:1187: TypeError
```
