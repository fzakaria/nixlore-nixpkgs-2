From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mitmproxy uninstallable in NixOS 20.09
Date: Tue, 17 Nov 2020 18:28:05 +0000
Message-ID: <103992.c729117729@nixpkgs.nixlore.dev>
In-Reply-To: <103992@nixpkgs.nixlore.dev>
References: <103992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103992#issuecomment-729117729
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have same failures in unstable channel
> E               mitmproxy.exceptions.InvalidCertificateException: Certificate verification error for example.mitmproxy.org: > self signed certificate (errno: 18, depth: 0)
>
> mitmproxy/net/tcp.py:399: InvalidCertificateException
> _ TestHTTPSUpstreamServerVerificationWTrustedCert.test_verification_w_confdir __
>

> >           assert "Cannot validate hostname, SNI missing." in str(c.ssl_verification_error)
> E           AssertionError: assert 'Cannot validate hostname, SNI missing.' in 'Certificate verification error for None: self > signed certificate (errno: 18, depth: 0)'
> E            +  where 'Certificate verification error for None: self signed certificate (errno: 18, depth: 0)' = str(InvalidCertificateException('Certificate verification error for None: self signed certificate (errno: 18, depth: 0)'))
> E            +    where InvalidCertificateException('Certificate verification error for None: self signed certificate (errno: 18, depth: 0)') = <mitmproxy.net.tcp.TCPClient object at 0x7fffe4149d00>.ssl_verification_error
>
> test/mitmproxy/net/test_tcp.py:303: AssertionError
> _ TestSSLUpstreamCertVerificationWValidCertChain.test_mode_strict_w_pemfile_should_pass _

> >       raise exception_type(errors)
> E       OpenSSL.SSL.Error: [('SSL routines', 'tls_process_server_certificate', 'certificate verify failed')]
>
> /nix/store/6nc0npzz9sxqczgxx6vy87x9wnm4gfxl-python3.8-pyOpenSSL-19.1.0/lib/python3.8/site-packages/OpenSSL/_util.py:54: Error
>
> During handling of the above exception, another exception occurred:
>
> self = <test.mitmproxy.net.test_tcp.TestSSLUpstreamCertVerificationWValidCertChain object at 0x7fffe435ad00>
tdata = <mitmproxy.utils.data.Data object at 0x7fffe435ad90>
>
>     def test_mode_strict_w_confdir_should_pass(self, tdata):
>         c = tcp.TCPClient(("127.0.0.1", self.port))
>         with c.connect():
>           c.convert_to_tls(
>                 sni="example.mitmproxy.org",
>                 verify=SSL.VERIFY_PEER,
>                 ca_path=cdata.path("data/verificationcerts/")
>             )
>
> test/mitmproxy/net/test_tcp.py:344:
