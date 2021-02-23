From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver: init at 9.0.0
Date: Tue, 23 Feb 2021 11:53:03 +0000
Message-ID: <114090.c784147151@nixpkgs.nixlore.dev>
In-Reply-To: <114090@nixpkgs.nixlore.dev>
References: <114090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114090#issuecomment-784147151
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a derivation that builds:
```nix
{ stdenv, lib, fetchFromGitHub, autoreconfHook, perl, openssl, pcre, zlib }:

stdenv.mkDerivation rec {
  pname = "trafficserver";
  version = "9.0.0";

  src = fetchFromGitHub {
    owner = "apache";
    repo = pname;
    rev = version;
    sha256 = "sha256-PmfgZGs0A5A21UpShPsBpzZULZPJYnbyeJLNuPgmeh8=";
  };

  nativeBuildInputs = [
    autoreconfHook
    perl
    openssl.dev
    pcre.dev
    zlib.dev
  ];

  configureFlags = [
    "--with-openssl=${openssl.dev}"
    "--with-pcre=${pcre.dev}"
    "--with-experimental-plugins"
  ];

  meta = with lib; {
    homepage = "https://trafficserver.apache.org";
    # Refers to a non-existant 10.0 and isn't very changelog-ie
    # changelog = "https://docs.trafficserver.apache.org/en/latest/release-notes/index.en.html";
    # Should exist according to previous releases (8 & 7) but hasn't been commited
    # changelog = "https://github.com/apache/trafficserver/blob/${version}/CHANGELOG-${version}";
    description = "A fast, scalable and extensible HTTP/1.1 and HTTP/2 compliant caching proxy server";
    longDescription = ''
      Traffic Server is a high-performance building block for cloud services.
      It's more than just a caching proxy server; it also has support for
      plugins to build large scale web applications.
    '';
    license = licenses.asl20;
    maintainers = with maintainers; [ joaquinito2051 ];
    platforms = platforms.all;
  };
}
```
  Result
result ⇒ /nix/store/dgdzy2hp8iw3h9k3i04j4plb0ylmy4m7-trafficserver-9.0.0
├── bin
│  ├── traffic_cache_tool
│  ├── traffic_crashlog
│  ├── traffic_ctl
│  ├── traffic_layout
│  ├── traffic_logcat
│  ├── traffic_logstats
│  ├── traffic_manager
│  ├── traffic_server
│  ├── traffic_via
│  ├── trafficserver
│  ├── tspush
│  └── tsxs
├── etc
│  └── trafficserver
│     ├── body_factory
│     │  └── default
│     │     ├── access#denied
│     │     ├── access#proxy_auth_required
│     │     ├── access#ssl_forbidden
│     │     ├── cache#not_in_cache
│     │     ├── cache#read_error
│     │     ├── connect#dns_failed
│     │     ├── connect#failed_connect
│     │     ├── connect#hangup
│     │     ├── default
│     │     ├── interception#no_host
│     │     ├── README
│     │     ├── redirect#moved_permanently
│     │     ├── redirect#moved_temporarily
│     │     ├── request#cycle_detected
│     │     ├── request#invalid_content_length
│     │     ├── request#no_content_length
│     │     ├── request#no_host
│     │     ├── request#scheme_unsupported
│     │     ├── request#syntax_error
│     │     ├── request#uri_len_too_long
│     │     ├── response#bad_response
│     │     ├── response#bad_version
│     │     ├── timeout#activity
│     │     ├── timeout#inactivity
│     │     ├── transcoding#unsupported
│     │     └── urlrouting#no_mapping
│     ├── cache.config
│     ├── hosting.config
│     ├── ip_allow.yaml
│     ├── logging.yaml
│     ├── parent.config
│     ├── plugin.config
│     ├── records.config
│     ├── remap.config
│     ├── sni.yaml
│     ├── socks.config
│     ├── splitdns.config
│     ├── ssl_multicert.config
│     ├── storage.config
│     ├── strategies.yaml
│     ├── trafficserver-release
│     └── volume.config
├── include
│  ├── ts
│  │  ├── apidefs.h
│  │  ├── experimental.h
│  │  ├── mgmtapi.h
│  │  ├── remap.h
│  │  └── ts.h
│  └── tscpp
│     ├── api
│     │  ├── Async.h
│     │  ├── AsyncHttpFetch.h
│     │  ├── AsyncTimer.h
│     │  ├── CaseInsensitiveStringComparator.h
│     │  ├── ClientRequest.h
│     │  ├── Continuation.h
│     │  ├── GlobalPlugin.h
│     │  ├── GzipDeflateTransformation.h
│     │  ├── GzipInflateTransformation.h
│     │  ├── Headers.h
│     │  ├── HttpMethod.h
│     │  ├── HttpStatus.h
│     │  ├── HttpVersion.h
│     │  ├── InterceptPlugin.h
│     │  ├── Logger.h
│     │  ├── noncopyable.h
│     │  ├── Plugin.h
│     │  ├── PluginInit.h
│     │  ├── RemapPlugin.h
│     │  ├── Request.h
│     │  ├── Response.h
│     │  ├── Stat.h
│     │  ├── Transaction.h
│     │  ├── TransactionPlugin.h
│     │  ├── TransformationPlugin.h
│     │  ├── Url.h
│     │  └── utils.h
│     └── util
│        ├── IntrusiveDList.h
│        ├── PostScript.h
│        └── TextView.h
├── lib
│  ├── libtscore.la
│  ├── libtscore.so ⇒ libtscore.so.9.0.0
│  ├── libtscore.so.9 ⇒ libtscore.so.9.0.0
│  ├── libtscore.so.9.0.0
│  ├── libtscppapi.la
│  ├── libtscppapi.so ⇒ libtscppapi.so.9.0.0
│  ├── libtscppapi.so.9 ⇒ libtscppapi.so.9.0.0
│  ├── libtscppapi.so.9.0.0
│  ├── libtscpputil.la
│  ├── libtscpputil.so ⇒ libtscpputil.so.9.0.0
│  ├── libtscpputil.so.9 ⇒ libtscpputil.so.9.0.0
│  ├── libtscpputil.so.9.0.0
│  ├── libtsmgmt.la
│  ├── libtsmgmt.so ⇒ libtsmgmt.so.9.0.0
│  ├── libtsmgmt.so.9 ⇒ libtsmgmt.so.9.0.0
│  ├── libtsmgmt.so.9.0.0
│  ├── perl5
│  │  ├── Apache
│  │  │  ├── TS
│  │  │  │  ├── AdminClient.pm
│  │  │  │  ├── Config
│  │  │  │  │  └── Records.pm
│  │  │  │  └── Config.pm
│  │  │  └── TS.pm
│  │  └── x86_64-linux-thread-multi
│  │     ├── auto
│  │     │  └── Apache
│  │     │     └── TS
│  │     └── perllocal.pod
│  ├── pkgconfig
│  │  └── trafficserver.pc
│  ├── plugin_init_fail.la
│  ├── plugin_init_fail.so
│  ├── plugin_instinit_fail.la
│  ├── plugin_instinit_fail.so
│  ├── plugin_missing_deleteinstance.la
│  ├── plugin_missing_deleteinstance.so
│  ├── plugin_missing_doremap.la
│  ├── plugin_missing_doremap.so
│  ├── plugin_missing_init.la
│  ├── plugin_missing_init.so
│  ├── plugin_missing_newinstance.la
│  ├── plugin_missing_newinstance.so
│  ├── plugin_required_cb.la
│  ├── plugin_required_cb.so
│  ├── plugin_testing_calls.la
│  ├── plugin_testing_calls.so
│  ├── plugin_v1.la
│  ├── plugin_v1.so
│  ├── plugin_v2.la
│  └── plugin_v2.so
├── libexec
│  └── trafficserver
│     ├── authproxy.la
│     ├── authproxy.so
│     ├── background_fetch.la
│     ├── background_fetch.so
│     ├── cache_promote.la
│     ├── cache_promote.so
│     ├── cache_range_requests.la
│     ├── cache_range_requests.so
│     ├── cachekey.la
│     ├── cachekey.so
│     ├── certifier.la
│     ├── certifier.so
│     ├── combo_handler.la
│     ├── combo_handler.so
│     ├── compress.la
│     ├── compress.so
│     ├── conf_remap.la
│     ├── conf_remap.so
│     ├── escalate.la
│     ├── escalate.so
│     ├── esi.la
│     ├── esi.so
│     ├── generator.la
│     ├── generator.so
│     ├── header_rewrite.la
│     ├── header_rewrite.so
│     ├── healthchecks.la
│     ├── healthchecks.so
│     ├── libloader.la
│     ├── libloader.so
│     ├── multiplexer.la
│     ├── multiplexer.so
│     ├── prefetch.la
│     ├── prefetch.so
│     ├── regex_remap.la
│     ├── regex_remap.so
│     ├── regex_revalidate.la
│     ├── regex_revalidate.so
│     ├── remap_purge.la
│     ├── remap_purge.so
│     ├── s3_auth.la
│     ├── s3_auth.so
│     ├── server_push_preload.la
│     ├── server_push_preload.so
│     ├── stats_over_http.la
│     ├── stats_over_http.so
│     ├── tcpinfo.la
│     ├── tcpinfo.so
│     ├── xdebug.la
│     └── xdebug.so
├── share
│  ├── man
│  │  └── man3
│  │     ├── Apache::TS.3.gz
│  │     ├── Apache::TS::AdminClient.3.gz
│  │     └── Apache::TS::Config::Records.3.gz
│  └── trafficserver
└── var
   ├── log
   │  └── trafficserver
   └── trafficserver

---

edit: as a note it took quite a while to build & I've not used this yet

Also some of the files in the result probably need culling

There seem to be some runtime dependencies: `./result/bin/trafficserver: line 108: sed: command not found`
