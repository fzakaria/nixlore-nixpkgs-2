From: "3nprob" <3nprob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS responses are cached
Date: Thu, 09 Sep 2021 08:27:39 +0000
Message-ID: <135888.c915875158@nixpkgs.nixlore.dev>
In-Reply-To: <135888@nixpkgs.nixlore.dev>
References: <135888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135888#issuecomment-915875158
X-GitHub-Login: 3nprob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed.  

When changing nameserver in /etc/resolv.conf, nslookup and dig resolve through new server but other applications return a  cached result. No systemd-resolved/local DNS services or entries in /etc/hosts

Restarting nscd yields the new entry.

```
# echo "nameserver $NS1" > /etc/resolv.conf
# nslookup $HOST
Server:         $NS1
Address:        $NS1#53

Name:   $HOST
Address: $IP1

# getent hosts $HOST
$IP1  $HOST

# echo "nameserver $NS2" > /etc/resolv.conf
# nslookup $HOST
Server:         $NS2
Address:        $NS2#53

Name:   $HOST
Address: $IP2

# getent hosts $HOST
$IP1  $HOST

# grep hosts /etc/nsswitch.conf
hosts:     files mymachines dns myhostname

# grep hosts /etc/nscd.conf
enable-cache            hosts           yes
positive-time-to-live   hosts           0
negative-time-to-live   hosts           0
shared                  hosts           yes

# systemctl restart nscd
# getent hosts $HOST
$IP2  $HOST
```
