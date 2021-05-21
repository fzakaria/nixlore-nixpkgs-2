From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix generated kubeconfig
Date: Fri, 21 May 2021 13:03:45 +0000
Message-ID: <123831.r665440542@nixpkgs.nixlore.dev>
In-Reply-To: <123831@nixpkgs.nixlore.dev>
References: <123831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123831#pullrequestreview-665440542
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.
before, the parsed kubeconfig looks like this:
```
[nix-shell:/etc/kubernetes]# kubectl --kubeconfig cluster-admin.kubeconfig config view
apiVersion: v1
clusters:
- cluster:
    certificate-authority: /var/lib/kubernetes/secrets/ca.pem
    server: https://redacted:6443
  name: local
contexts:
- context:
    cluster: local
    user: cluster-admin
  name: ""
current-context: ""
kind: Config
preferences: {}
users:
- name: cluster-admin
  user:
    client-certificate: /var/lib/kubernetes/secrets/cluster-admin.pem
    client-key: /var/lib/kubernetes/secrets/cluster-admin-key.pem
```
(note the context name "")


with these changes, it looks correct:
```
[nix-shell:/etc/kubernetes]# kubectl --kubeconfig cluster-admin.kubeconfig config view
apiVersion: v1
clusters:
- cluster:
    certificate-authority: /var/lib/kubernetes/secrets/ca.pem
    server: https://redacted:6443
  name: local
contexts:
- context:
    cluster: local
    user: cluster-admin
  name: local
current-context: local
kind: Config
preferences: {}
users:
- name: cluster-admin
  user:
    client-certificate: /var/lib/kubernetes/secrets/cluster-admin.pem
    client-key: /var/lib/kubernetes/secrets/cluster-admin-key.pem
```
Context name and current context are "local"

Reviewed-by: mattchrist <mattchrist@users.noreply.github.com>
