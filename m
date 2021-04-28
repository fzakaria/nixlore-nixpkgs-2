From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: webdav share not mounted via point-and-click
Date: Wed, 28 Apr 2021 14:07:05 +0000
Message-ID: <110477.c828485156@nixpkgs.nixlore.dev>
In-Reply-To: <110477@nixpkgs.nixlore.dev>
References: <110477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110477#issuecomment-828485156
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pinpointed the issue to IP resolving. Nautilus tries to use IPv6 when mounting and it fails.
So for now I force the avahi server to use IPv4-only with the following
```
<?xml version="1.0" standalone='no'?><!--*-nxml-*-->
<!DOCTYPE service-group SYSTEM "avahi-service.dtd">
<service-group>
 <name replace-wildcards="yes">%h</name>
  <!-- Limiting to the ipv4 protocol,
       otherwise clients like nautilus
       choose ipv6 and
       aparently it does not work -->
  <service protocol="ipv4">
   <type>_webdav._tcp</type>
   <port>8080</port>
   <txt-record>u=anonymous</txt-record>
   <txt-record>path=/webdav/</txt-record> 
  </service>
</service-group>
```
When I enable IPv6 on the server side: `<service protocol="ipv6">` the webdav share dissapears from nautilus altogether.

I'll try to dig deeper to see what I can find.
