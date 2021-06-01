From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Tue, 01 Jun 2021 14:52:07 +0000
Message-ID: <119236.c852190366@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-852190366
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state of things is very headache-inducing. I have a couple of VPSs, both under the same domain:

```
v@host1 ~> uname -n
host1
v@host1 ~> cat /etc/hostname
host1
v@host1 ~> cat /etc/hosts
127.0.0.1 localhost
::1 localhost
127.0.0.2 host1.example.com host1
::1 host1.example.com host1
v@host1 ~> hostname
host1
v@host1 ~> hostname -f
host1.example.com
v@host1 ~> nixos-option networking.hostName networking.domain | grep -A1 Value
Value:
"host1"
--
Value:
"example.com"
```

Here's what Python thinks is going on:

```python3
>>> import socket
>>> socket.gethostname()
'host1'
>>> socket.getfqdn()
'localhost'
>>> socket.getfqdn('host1')
'localhost'
>>> socket.getfqdn('host1.example.com')
'localhost'
>>> socket.getfqdn('example.com')
'host1'
>>> socket.getfqdn('host2.example.com')
'host2.example.com'
>>> socket.getfqdn('nixos.org')
'nixos.org'
```

This violates several assumptions, namely:
- that [`getfqdn()`](https://docs.python.org/3.8/library/socket.html#socket.getfqdn) returns the FQDN of the current machine
- that the FQDN of another machine in the same domain shares a suffix with the FQDN of the current machine
- that `getfqdn(fqdn)` returns its identity
- and I'm honestly not sure what's going on with `getfqdn` on the apex. that's just plain weird.

Here are the results when run on the second machine:

```python3
>>> import socket
>>> socket.gethostname()
'host2'
>>> socket.getfqdn('host1')
'host1.example.com'
>>> socket.getfqdn('host1.example.com')
'host1.example.com'
>>> socket.getfqdn('example.com')
'host1.example.com'
>>> socket.getfqdn('host2.example.com')
'localhost'
```

And here's my laptop's perspective:

```python3
>>> import socket
>>> socket.gethostname()
'laptop'
>>> socket.getfqdn('host1.example.com')
'host1.example.com'
>>> socket.getfqdn('example.com')
'host1.example.com'
>>> socket.getfqdn('host2.example.com')
'host2.example.com'
```

All three of these should be giving the same results.
