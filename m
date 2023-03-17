From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Portunus doesn't just listen on localhost in NixOS
Date: Fri, 17 Mar 2023 15:40:02 +0000
Message-ID: <221678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221678
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option ```services.portunus.port``` is described as:

```
Description: Port where the Portunus webserver should listen on. This must be put behind a
  TLS-capable reverse proxy because Portunus only listens on localhost.
```
Declared in: [nixos/modules/services/misc/portunus.nix](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/nixos/modules/services/misc/portunus.nix)

But this is inaccurate, it listens on *:8080, which is a potential security issue.

```
$ sudo ss --listening  -t --processes
State    Recv-Q   Send-Q       Local Address:Port              Peer Address:Port   Process
LISTEN   0        2048               0.0.0.0:ldap                   0.0.0.0:*       users:(("slapd",pid=621556,fd=7))
LISTEN   0        4096                     *:http-alt                     *:*       users:(("portunus-server",pid=621554,fd=11))
LISTEN   0        2048                  [::]:ldap                      [::]:*       users:(("slapd",pid=621556,fd=8))
```

NOTE: I haven't looked at the ldap sockets in this issue, but there they are too.

I've patched the module to try ```[::]:8080```, ```[::1]:8080```, ```localhost:8080```, and ```127.0.0.1:8080``` for the value of ```PORTUNUS_SERVER_HTTP_LISTEN```. Here are the results tested with an http client and with ss:

| PORTUNUS_SERVER_HTTP_LISTEN | [::]:8080                 | [::1]:8080         | localhost:8080      | 127.0.0.1:8080     |
|-----------------------------|---------------------------|--------------------|---------------------|--------------------|
| http://127.0.0.1:8080/      | Portunus                  | connection refused | malformed env. var. | Portunus           |
| http://localhost:8080/      | Portunus                  | Portunus           |                     | Portunus           |
| http://192.168.1.27:8080    | Portunus                  | connection refused |                     | connection refused |
| http://[::1]:8080           | Portunus                  | Portunus           |                     | connection refused |
| ipv6 link local address     | not supported by browsers |                    |                     |                    |
| ss --listening -t --numeric | *:8080                    | [::1]:8080        |                     | 127.0.0.1:8080     |

My /etc/hosts maps both127.0.0.1 and ::1 to localhost, so the documented behavior seems impossible. Unless there is a valid notation which captures both loopbacks (please advise), I'll use ```::1``` in the PR, which is the unique IPv6 loopback, and change the documentation to suit.

### Notify maintainers

@majewsky, @SuperSandro2000,  take a look. I'll close the issue on the Portunus site, since the problem is here in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221678
