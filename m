From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: add missing python library
Date: Sat, 21 Jan 2023 00:02:33 +0000
Message-ID: <210705.c1399087857@nixpkgs.nixlore.dev>
In-Reply-To: <210705@nixpkgs.nixlore.dev>
References: <210705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210705#issuecomment-1399087857
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails successfully due to the missing library. :partying_face: 

```
monA # [  198.672953] ceph-mgr[5931]: 2023-01-20T23:35:50.854+0000 7f0567fff640 -1 dashboard.serve:                                               
monA # [  198.680830] ceph-mgr[5931]: 2023-01-20T23:35:50.854+0000 7f0567fff640 -1 Traceback (most recent call last):
monA # [  198.682508] ceph-mgr[5931]:   File "/nix/store/9dqwapw4b9r4vxgh2dccmc4x255wxhr7-ceph-16.2.10-lib/lib/ceph/mgr/dashboard/module.py", line 335, in serve
monA # [  198.684791] ceph-mgr[5931]:     mapper, parent_urls = Router.generate_routes(self.url_prefix)                                           
monA # [  198.686271] ceph-mgr[5931]:   File "/nix/store/9dqwapw4b9r4vxgh2dccmc4x255wxhr7-ceph-16.2.10-lib/lib/ceph/mgr/dashboard/controllers/_router.py", line 52, in generate_routes
monA # [  198.688732] ceph-mgr[5931]:     mapper = cherrypy.dispatch.RoutesDispatcher()                                                           
monA # [  198.690018] ceph-mgr[5931]:   File "/nix/store/079sjiv8nbahmhlfsw3l1ly9grfi0x6s-python3-3.9.16-env/lib/python3.9/site-packages/cherrypy/_cpdispatch.py", line 506, in __init__
monA # [  198.692549] ceph-mgr[5931]:     import routes                                                                                           
monA # [  198.693451] ceph-mgr[5931]: ModuleNotFoundError: No module named 'routes'                                                               
monA # [  200.339276] ceph-mon[873]: 2023-01-20T23:35:52.518+0000 7f27fd7fb640 -1 log_channel(cluster) log [ERR] : Health check failed: Module 'dashboard' has failed: No module named 'routes' (MGR_MODULE_ERROR)
