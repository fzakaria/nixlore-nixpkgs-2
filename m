From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: 2.7.0 -> 2.7.1
Date: Thu, 24 Feb 2022 19:05:53 +0000
Message-ID: <161589.c1050168837@nixpkgs.nixlore.dev>
In-Reply-To: <161589@nixpkgs.nixlore.dev>
References: <161589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161589#issuecomment-1050168837
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmmm looks like this causes `umap-learn` to fail by a narrow margin

```
_______________ test_densmap_trustworthiness_on_iris_supervised ________________

iris = {'data': array([[5.1, 3.5, 1.4, 0.2],
       [4.9, 3. , 1.4, 0.2],
       [4.7, 3.2, 1.3, 0.2],
       [4.6, 3.1, 1.5,... width (cm)', 'petal length (cm)', 'petal width (cm)'], 'filename': 'iris.csv', 'data_module': 'sklearn.datasets.data'}

    def test_densmap_trustworthiness_on_iris_supervised(iris):
        densmap_iris_model = UMAP(
            n_neighbors=10,
            min_dist=0.01,
            random_state=42,
            densmap=True,
            verbose=True,
        ).fit(iris.data, y=iris.target)
        embedding = densmap_iris_model.embedding_
        trust = trustworthiness(iris.data, embedding, n_neighbors=10)
>       assert (
            trust >= 0.97
        ), "Insufficiently trustworthy embedding for" "iris dataset: {}".format(trust)
E       AssertionError: Insufficiently trustworthy embedding foriris dataset: 0.9679405204460967
E       assert 0.9679405204460967 >= 0.97

umap/tests/test_densmap.py:78: AssertionError
```

Edit: but it fails on my system on `master` anyway so probably unrelated.
