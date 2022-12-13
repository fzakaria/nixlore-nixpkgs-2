From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grpc: does not build on aarch64-linux
Date: Tue, 13 Dec 2022 08:02:18 +0000
Message-ID: <205887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205887
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

on an x86_64-linux machine:
1. `git checkout f0dda807b29b61d1ab4ec44662767d0f9bd221b3` (latest `master` at time of writing)
2. `nix build '.#legacyPackages.aarch64-linux.grpc'`

alternative command which fails in the same manner:
1. `nix-build -A pkgsCross.aarch64-multiplatform.grpc`

### Build log
```
error: builder for '/nix/store/gxgq2jm9wf8sjlcxm8dms0njlarm9agd-grpc-1.51.1.drv' failed with exit code 2;
       last 10 log lines:
       > [ 40%] Building CXX object CMakeFiles/grpc_unsecure.dir/src/core/plugin_registry/grpc_plugin_registry.cc.o
       > [ 40%] Building CXX object CMakeFiles/grpc_unsecure.dir/src/core/plugin_registry/grpc_plugin_registry_noextra.cc.o
       > [ 40%] Building CXX object CMakeFiles/grpc_unsecure.dir/src/core/tsi/alts/handshaker/transport_security_common_api.cc.o
       > [ 40%] Building CXX object CMakeFiles/grpc_unsecure.dir/src/core/tsi/fake_transport_security.cc.o
       > [ 40%] Building CXX object CMakeFiles/grpc_unsecure.dir/src/core/tsi/local_transport_security.cc.o
       > [ 40%] Building CXX object CMakeFiles/grpc_unsecure.dir/src/core/tsi/transport_security.cc.o
       > [ 40%] Building CXX object CMakeFiles/grpc_unsecure.dir/src/core/tsi/transport_security_grpc.cc.o
       > [ 40%] Linking CXX shared library libgrpc_unsecure.so
       > [ 40%] Built target grpc_unsecure
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/gxgq2jm9wf8sjlcxm8dms0njlarm9agd-grpc-1.51.1.drv'.
```
`nix log /nix/store/gxgq2jm9wf8sjlcxm8dms0njlarm9agd-grpc-1.51.1.drv` reveals:
```
[ 16%] Building CXX object CMakeFiles/grpc.dir/src/core/ext/filters/client_channel/resolver/xds/xds_resolver.cc.o
In file included from /nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/bits/move.h:55,
                 from /nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/bits/stl_pair.h:59,
                 from /nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/utility:70,
                 from /nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/algorithm:60,
                 from /build/source/src/core/ext/filters/client_channel/resolver/xds/xds_resolver.cc:22:
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/type_traits: In instantiation of 'struct std::is_constructible<grpc_core::XdsListenerResource::FilterChainData>':
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/type_traits:2912:25:   required from 'constexpr const bool std::is_constructible_v<grpc_core::XdsListenerResource::FilterChainData>'
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/optional:479:66:   required by substitution of 'template<class ... _Args, typename std::enable_if<is_constructible_v<grpc_core::XdsListenerResource::FilterChainData, _Args&& ...>, bool>::type <anonymous> > constexpr std::_Optional_base<grpc_core::XdsListenerResource::FilterChainData, false, false>::_Optional_base(std::in_place_t, _Args&& ...) [with _Args = {}; typename std::enable_if<is_constructible_v<grpc_core::XdsListenerResource::FilterChainData, _Args&& ...>, bool>::type <anonymous> = <missing>]'
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/type_traits:883:12:   required from 'struct std::is_constructible<grpc_core::XdsListenerResource::TcpListener, const grpc_core::XdsListenerResource::TcpListener&>'
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/type_traits:901:12:   required from 'struct std::__is_copy_constructible_impl<grpc_core::XdsListenerResource::TcpListener, true>'
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/type_traits:907:12:   required from 'struct std::is_copy_constructible<grpc_core::XdsListenerResource::TcpListener>'
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/type_traits:2918:25:   required from 'constexpr const bool std::is_copy_constructible_v<grpc_core::XdsListenerResource::TcpListener>'
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/variant:275:5:   required from 'constexpr const bool std::__detail::__variant::_Traits<grpc_core::XdsListenerResource::HttpConnectionManager, grpc_core::XdsListenerResource::TcpListener>::_S_copy_ctor'
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/variant:1237:11:   required from 'class std::variant<grpc_core::XdsListenerResource::HttpConnectionManager, grpc_core::XdsListenerResource::TcpListener>'
/build/source/src/core/ext/xds/xds_listener.h:189:53:   required from here
/nix/store/vqahla84p6l26vg2wdan1kmfkxddmvsv-gcc-9.5.0/include/c++/9.5.0/type_traits:883:12: error: default member initializer for 'grpc_core::XdsListenerResource::DownstreamTlsContext::require_client_certificate' required before the end of its enclosing class
  883 |     struct is_constructible
      |            ^~~~~~~~~~~~~~~~
In file included from /build/source/src/core/ext/filters/client_channel/resolver/xds/xds_resolver.cc:61:
/build/source/src/core/ext/xds/xds_listener.h:83:37: note: defined here
   83 |     bool require_client_certificate = false;
      |                                     ^~~~~~~~
```
### Additional context

grpc was updated 12 days ago: <https://github.com/NixOS/nixpkgs/pull/202298>. PR shows it was built for x86_64-linux (which does build for me), no data on aarch64.

### Notify maintainers

@LnL7 @marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[colin@desko:~]$ nix-info -m
 - system: `0`
 - host os: `Linux 5.15.82, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205887
